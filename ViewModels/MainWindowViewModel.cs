using System;
using System.Collections.ObjectModel;
using System.Linq;
using System.Threading.Tasks;
using Avalonia;
using Avalonia.Controls.ApplicationLifetimes;
using CommunityToolkit.Mvvm.ComponentModel;
using CommunityToolkit.Mvvm.Input;
using Microsoft.EntityFrameworkCore;
using Microsoft.Extensions.DependencyInjection;
using OBUV.Entities;
using OBUV.Models;
using OBUV.Services;
using OBUV.Views;

namespace OBUV.ViewModels;

public partial class MainWindowViewModel : ObservableObject
{
    private readonly AnaContext _db;
    private readonly AuthService _auth;
    private readonly IServiceProvider _serviceProvider;

    [ObservableProperty] private User? _currentUser;
    
    public string UserFullName => CurrentUser is null ? "Гость" : $"{CurrentUser.Lastname} {CurrentUser.Firstname}";
    public bool IsAdmin => CurrentUser?.RoleId == 1;
    public bool IsManager => CurrentUser?.RoleId == 2;
    public bool IsGuest => CurrentUser is null;
    
    public ObservableCollection<string> AvailableSizes { get; } = new();
    public ObservableCollection<string> AvailableSorts { get; } = new() 
    { 
        "Без сортировки", "Цена (по возрастанию)", "Цена (по убыванию)" 
    };
    
    public ObservableCollection<Product> Products { get; } = new();
    
    // НОВОЕ: Корзина
    public ObservableCollection<CartItem> Cart { get; } = new();

    [ObservableProperty] private string _searchText = "";
    [ObservableProperty] private string _selectedSize = "Все";
    [ObservableProperty] private string _selectedSort = "Без сортировки";

    public MainWindowViewModel(AnaContext db, AuthService auth, IServiceProvider serviceProvider)
    {
        _db = db;
        _auth = auth;
        _serviceProvider = serviceProvider;
        
        _ = LoadSizesAsync(); 
    }

    partial void OnSearchTextChanged(string value) => _ = LoadProductsAsync();
    partial void OnSelectedSizeChanged(string value) => _ = LoadProductsAsync();
    partial void OnSelectedSortChanged(string value) => _ = LoadProductsAsync();

    public void SetUser(User? user)
    {
        CurrentUser = user;
        OnPropertyChanged(nameof(UserFullName));
        OnPropertyChanged(nameof(IsAdmin));
        OnPropertyChanged(nameof(IsManager));
        OnPropertyChanged(nameof(IsGuest));
    }

    public async Task LoadSizesAsync()
    {
        AvailableSizes.Clear();
        AvailableSizes.Add("Все");
        try
        {
            var sizes = await _db.ProductStocks.Select(ps => ps.Size).Distinct().OrderBy(s => s).ToListAsync();
            foreach (var size in sizes) AvailableSizes.Add(size.ToString("0.##")); 
        }
        catch (Exception ex) { Console.WriteLine("[DEBUG] ОШИБКА: " + ex.Message); }
    }

        [RelayCommand]
    private void OpenAddProduct()
    {
        var window = _serviceProvider.GetRequiredService<AddProductWindow>();
        var vm = _serviceProvider.GetRequiredService<AddProductViewModel>();
        
        window.DataContext = vm;
        
        vm.ProductAdded += () =>
        {
            _ = LoadProductsAsync();
            window.Close();
        };

        // ВАЖНО: Используем ShowDialog и передаем ему текущее окно как родителя
        if (Application.Current?.ApplicationLifetime is IClassicDesktopStyleApplicationLifetime desktop)
        {
            var owner = desktop.Windows.OfType<MainWindow>().FirstOrDefault();
            if (owner != null)
            {
                window.ShowDialog(owner);
                return;
            }
        }
        
        window.Show(); // Запасной вариант
    }
    
        [RelayCommand]
    private async Task DeleteProduct(Product product)
    {
        if (product == null) return;

        try
        {
            // Удаляем связанные остатки (product_stock)
            var stocks = await _db.ProductStocks.Where(ps => ps.ProductId == product.Id).ToListAsync();
            _db.ProductStocks.RemoveRange(stocks);
            
            // Удаляем сам товар
            _db.Products.Remove(product);
            await _db.SaveChangesAsync();

            // Обновляем список на экране
            Products.Remove(product);
        }
        catch (Exception ex)
        {
            Console.WriteLine("Ошибка удаления товара: " + ex.Message);
        }
    }

    [RelayCommand]
    public async Task LoadProductsAsync()
    {
        var query = _db.Products.Include(p => p.ProductStocks).AsQueryable();

        if (!string.IsNullOrWhiteSpace(SearchText))
            query = query.Where(p => p.Name.Contains(SearchText));

        if (SelectedSize != "Все" && float.TryParse(SelectedSize, out float selectedSizeVal))
        {
            int targetSize = (int)Math.Round(selectedSizeVal);
            query = query.Where(p => p.ProductStocks.Any(ps => (int)Math.Round(ps.Size) == targetSize && ps.Quantity > 0));
        }

        if (SelectedSort == "Цена (по возрастанию)") query = query.OrderBy(p => p.Price);
        else if (SelectedSort == "Цена (по убыванию)") query = query.OrderByDescending(p => p.Price);
        else query = query.OrderBy(p => p.Id);

        var sortedList = await query.ToListAsync();

        Products.Clear();
        foreach (var p in sortedList) Products.Add(p);
    }

    // НОВОЕ: Добавление товара в корзину
    [RelayCommand]
    private void AddToCart(Product product)
    {
        if (product == null) return;

        // В реальном приложении размер должен выбирать пользователь. 
        // Для простоты берем первый доступный размер из остатков.
        var stock = product.ProductStocks.FirstOrDefault(ps => ps.Quantity > 0);
        if (stock == null) return; // Нет в наличии

        int size = (int)Math.Round(stock.Size);

        // Проверяем, есть ли уже такой товар и размер в корзине
        var existingItem = Cart.FirstOrDefault(c => c.Product.Id == product.Id && c.Size == size);
        if (existingItem != null)
        {
            existingItem.Quantity++; // Если есть, увеличиваем количество
        }
        else
        {
            Cart.Add(new CartItem(product, size)); // Если нет, добавляем новую позицию
        }
    }

    // НОВОЕ: Открытие окна корзины
        // Открытие окна корзины
    [RelayCommand]
    private void OpenCart()
    {
        var cartWindow = _serviceProvider.GetRequiredService<CartWindow>();
        var cartVm = _serviceProvider.GetRequiredService<CartViewModel>();
        
        // Передаем корзину и пользователя в ViewModel корзины
        cartVm.Initialize(Cart, CurrentUser);
        
        cartWindow.DataContext = cartVm;
        
        // Просто показываем окно, не привязываясь к MainWindow
        cartWindow.Show(); 
    }
        [RelayCommand]
    private void OpenOrders()
    {
        var ordersWindow = _serviceProvider.GetRequiredService<OrdersWindow>();
        var ordersVm = _serviceProvider.GetRequiredService<OrdersViewModel>();
        
        ordersWindow.DataContext = ordersVm;
        ordersWindow.Show();
    }
    [RelayCommand]
    private void Logout()
    {
        if (Application.Current?.ApplicationLifetime is IClassicDesktopStyleApplicationLifetime desktop)
        {
            var loginWindow = _serviceProvider.GetRequiredService<LoginWindow>();
            var loginVm = _serviceProvider.GetRequiredService<LoginViewModel>();
            loginWindow.DataContext = loginVm;

            loginVm.LoginSucceeded += (user) =>
            {
                var newMainWindow = _serviceProvider.GetRequiredService<MainWindow>();
                var newMainVm = _serviceProvider.GetRequiredService<MainWindowViewModel>();
                
                newMainVm.SetUser(user);
                _ = newMainVm.LoadProductsAsync();
                
                newMainWindow.DataContext = newMainVm;
                newMainWindow.Show();
                loginWindow.Close();
            };

            loginWindow.Show();

            var windowsToClose = desktop.Windows.OfType<MainWindow>().ToList();
            foreach (var window in windowsToClose) window.Close();
        }
    }
}