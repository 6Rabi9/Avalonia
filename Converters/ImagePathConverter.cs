using System;
using System.Globalization;
using Avalonia.Data.Converters;
using Avalonia.Media.Imaging;
using Avalonia.Platform;

namespace OBUV.Converters;

public class ImagePathConverter : IValueConverter
{
    public object? Convert(object? value, Type targetType, object? parameter, CultureInfo culture)
    {
        var imageName = value as string;
        if (string.IsNullOrWhiteSpace(imageName)) return null;

        try
        {
            // Формируем путь к картинке в папке images
            var uri = new Uri($"avares://OBUV/images/{imageName}");
            if (AssetLoader.Exists(uri))
            {
                return new Bitmap(AssetLoader.Open(uri));
            }
        }
        catch
        {
            // Если картинка не найдена — просто игнорируем
        }

        return null;
    }

    public object? ConvertBack(object? value, Type targetType, object? parameter, CultureInfo culture)
    {
        throw new NotImplementedException();
    }
}