using System;
using System.Collections.ObjectModel;
using System.Linq;
using System.Threading.Tasks;
using CommunityToolkit.Mvvm.ComponentModel;
using CommunityToolkit.Mvvm.Input;
using Microsoft.EntityFrameworkCore;
using OBUV.Entities;

namespace OBUV.ViewModels;

public partial class OrdersViewModel : ObservableObject
{
    private readonly AnaContext _db;

    public ObservableCollection<Order> Orders { get; } = new();

    public OrdersViewModel(AnaContext db)
    {
        _db = db;
        _ = LoadOrdersAsync();
    }

    [RelayCommand]
    public async Task LoadOrdersAsync()
    {
        Orders.Clear();
        var list = await _db.Orders.OrderByDescending(o => o.OrderDate).ToListAsync();
        foreach (var o in list) Orders.Add(o);
    }

    [RelayCommand]
    private async Task DeleteOrderAsync(Order order)
    {
        if (order == null) return;
        
        // Удаляем сначала позиции заказа, потом сам заказ
        var items = await _db.OrderItems.Where(oi => oi.OrderId == order.Id).ToListAsync();
        _db.OrderItems.RemoveRange(items);
        _db.Orders.Remove(order);
        
        await _db.SaveChangesAsync();
        Orders.Remove(order);
    }
}