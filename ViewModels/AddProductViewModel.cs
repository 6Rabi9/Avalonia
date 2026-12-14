using System;
using Avalonia;
using System.Collections.ObjectModel;
using System.Threading.Tasks;
using Avalonia.Controls;
using Avalonia.Platform.Storage;
using CommunityToolkit.Mvvm.ComponentModel;
using CommunityToolkit.Mvvm.Input;
using Microsoft.EntityFrameworkCore;
using OBUV.Entities;

namespace OBUV.ViewModels;

public partial class AddProductViewModel : ObservableObject
{
    private readonly AnaContext _db;

    [ObservableProperty] private string _name = "";
    [ObservableProperty] private decimal _price;
    [ObservableProperty] private string _imagePath = ""; // Путь к картинке
    [ObservableProperty] private string _selectedSize = "40";
    [ObservableProperty] private string _errorMessage = "";
    [ObservableProperty] private bool _isBusy;

    // Список доступных размеров для создания остатков
    public ObservableCollection<string> SizesList { get; } = new() { "36", "37", "38", "39", "40", "41", "42", "43", "44", "45" };

    public event Action? ProductAdded;

    public AddProductViewModel(AnaContext db)
    {
        _db = db;
    }

    // Команда открытия диалога выбора файла (вызывается из View)
    [RelayCommand]
    private async Task SelectImageAsync()
    {
        var topLevel = TopLevel.GetTopLevel(Application.Current?.ApplicationLifetime is Avalonia.Controls.ApplicationLifetimes.IClassicDesktopStyleApplicationLifetime desktop ? desktop.MainWindow : null!);
        if (topLevel == null) return;

        var files = await topLevel.StorageProvider.OpenFilePickerAsync(new FilePickerOpenOptions
        {
            Title = "Выберите картинку товара",
            AllowMultiple = false,
            FileTypeFilter = new[] { FilePickerFileTypes.ImageAll }
        });

        if (files.Count >= 1)
        {
            // Сохраняем только имя файла (программа будет искать его в папке images)
            ImagePath = files[0].Name; 
        }
    }

        [RelayCommand]
    private async Task SaveAsync()
    {
        ErrorMessage = "";
        if (string.IsNullOrWhiteSpace(Name) || Price <= 0)
        {
            ErrorMessage = "Введите название и цену";
            return;
        }

        IsBusy = true;
        try
        {
            // ВАЖНО: Создаем новый контекст базы данных только для этой операции,
            // чтобы избежать конфликта с уже загруженными товарами.
            using var db = new AnaContext();

            // Ищем первую попавшуюся категорию и производителя для привязки
            var cat = await db.Categories.FirstOrDefaultAsync();
            var subcat = await db.Subcategories.FirstOrDefaultAsync();
            var man = await db.Manufacturers.FirstOrDefaultAsync();

            if (cat == null || subcat == null || man == null)
            {
                ErrorMessage = "В базе нет категорий/производителей.";
                return;
            }

            // 1. Создаем товар
            var newProduct = new Product
            {
                Name = Name,
                Price = Price,
                Image = string.IsNullOrWhiteSpace(ImagePath) ? "default.png" : ImagePath,
                CategoryId = (uint)cat.Id,
                SubcategoryId = (uint)subcat.Id,
                ManufactureId = (uint)man.Id,
                Description = "Новый товар",
                Composition = "Не указано",
                SizeRange = SelectedSize + "-" + SelectedSize
            };

            db.Products.Add(newProduct);
            await db.SaveChangesAsync(); // Сохраняем, чтобы у товара появился Id

            // 2. Сразу добавляем остаток на склад (чтобы размер заработал в фильтре)
            var newStock = new ProductStock
            {
                ProductId = (uint)newProduct.Id, // Берем Id только что созданного товара
                Size = float.Parse(SelectedSize),
                Quantity = 10 // Добавляем 10 пар на склад
            };
            db.ProductStocks.Add(newStock);
            await db.SaveChangesAsync();

            // Сообщаем главному окну, что товар добавлен
            ProductAdded?.Invoke();
        }
        catch (Exception ex)
        {
            ErrorMessage = "Ошибка: " + (ex.InnerException?.Message ?? ex.Message);
        }
        finally
        {
            IsBusy = false;
        }
    }
}