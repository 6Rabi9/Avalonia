using CommunityToolkit.Mvvm.ComponentModel;
using OBUV.Entities;

namespace OBUV.Models;

public partial class CartItem : ObservableObject
{
    public Product Product { get; }
    
    // Размер, который выбрал пользователь (в вашей БД это float, но мы храним как int для удобства)
    public int Size { get; }

    [ObservableProperty] 
    private int _quantity = 1;

    public decimal TotalPrice => Product.Price * Quantity;

    public CartItem(Product product, int size)
    {
        Product = product;
        Size = size;
    }

    // При изменении количества обновляем итоговую цену
    partial void OnQuantityChanged(int value)
    {
        OnPropertyChanged(nameof(TotalPrice));
    }
}