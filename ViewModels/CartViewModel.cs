using System;
using System.Collections.ObjectModel;
using System.Linq;
using System.Threading.Tasks;
using CommunityToolkit.Mvvm.ComponentModel;
using CommunityToolkit.Mvvm.Input;
using Microsoft.EntityFrameworkCore;
using OBUV.Entities;
using OBUV.Models;

namespace OBUV.ViewModels;

public partial class CartViewModel : ObservableObject
{
    private AnaContext _db = null!;
    private ObservableCollection<CartItem> _cart = null!;
    private User? _currentUser;

    public ObservableCollection<CartItem> Cart => _cart;
    public bool CanCheckout => _currentUser != null;
    public decimal TotalSum => _cart.Sum(item => item.TotalPrice);

    public CartViewModel(AnaContext db)
    {
        _db = db;
    }

    public void Initialize(ObservableCollection<CartItem> cart, User? user)
    {
        _cart = cart;
        _currentUser = user;
        
        // Подписываемся на изменения в корзине, чтобы обновлять сумму
        _cart.CollectionChanged += (_, _) => UpdateTotalSum();
        foreach (var item in _cart)
        {
            item.PropertyChanged += (_, e) => { if (e.PropertyName == nameof(CartItem.Quantity)) UpdateTotalSum(); };
        }
        
        UpdateTotalSum();
    }

    private void UpdateTotalSum()
    {
        OnPropertyChanged(nameof(TotalSum));
    }

    [RelayCommand]
    private void RemoveItem(CartItem item)
    {
        _cart.Remove(item);
        UpdateTotalSum();
    }

                   [RelayCommand]
    private async Task CheckoutAsync()
    {
        if (!_cart.Any() || _currentUser == null) return;

        // Создаем НОВЫЙ контекст базы данных только для этой операции
        // (это гарантирует, что старые объекты не будут мешать)
        using var db = new AnaContext();

        try
        {
            // 1. Создаем заказ
            var order = new Order
            {
                OrderDate = DateTime.Now,
                Name = $"{_currentUser.Lastname} {_currentUser.Firstname}",
                UserId = (uint)_currentUser.Id, 
                Total = TotalSum,
                OrderNumber = (uint)new Random().Next(1000, 9999) 
            };

            db.Orders.Add(order);
            await db.SaveChangesAsync(); // Сохраняем, чтобы у заказа появился Id

            // 2. Добавляем позиции заказа
            foreach (var item in _cart)
            {
                var orderItem = new OrderItem
                {
                    OrderId = (uint)order.Id, 
                    ProductId = (uint)item.Product.Id, 
                    Quantity = (uint)item.Quantity, 
                    Size = item.Size,
                    UnitPrice = item.Product.Price
                };
                db.OrderItems.Add(orderItem);
                
                // Уменьшаем остаток на складе
                var stock = await db.ProductStocks.FirstOrDefaultAsync(s => s.ProductId == item.Product.Id && (int)Math.Round(s.Size) == item.Size);
                if (stock != null)
                {
                    stock.Quantity -= (uint)item.Quantity;
                }
            }

            await db.SaveChangesAsync();

            // 3. Очищаем корзину
            _cart.Clear();
            UpdateTotalSum();
        }
        catch (Exception ex)
{
    // Выводим настоящую причину ошибки
    Console.WriteLine("ОШИБКА: " + ex.Message);
    if (ex.InnerException != null)
    {
        Console.WriteLine("ВНУТРЕННЯЯ ОШИБКА: " + ex.InnerException.Message);
    }
}
        if (Avalonia.Application.Current?.ApplicationLifetime is Avalonia.Controls.ApplicationLifetimes.IClassicDesktopStyleApplicationLifetime desktop)
{
    var cartWindow = desktop.Windows.OfType<OBUV.Views.CartWindow>().FirstOrDefault();
    cartWindow?.Close();
}
    }
}