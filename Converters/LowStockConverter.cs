using System;
using System.Globalization;
using System.Linq;
using Avalonia.Data.Converters;
using Avalonia.Media;
using OBUV.Entities;

namespace OBUV.Converters;

public class LowStockConverter : IValueConverter
{
    public object? Convert(object? value, Type targetType, object? parameter, CultureInfo culture)
    {
        if (value is Product product)
        {
            // Считаем общий остаток на складе для всех размеров
            var totalStock = product.ProductStocks?.Sum(ps => ps.Quantity) ?? 0;
            if (totalStock <= 3)
            {
                // Возвращаем красный цвет, если остаток <= 3
                return new SolidColorBrush(Color.Parse("#FF8080")); 
            }
        }
        // Иначе прозрачный
        return new SolidColorBrush(Colors.Transparent);
    }

    public object? ConvertBack(object? value, Type targetType, object? parameter, CultureInfo culture) => throw new NotImplementedException();
}