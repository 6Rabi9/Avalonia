using System;
using System.IO;
using Avalonia.Controls;
using Avalonia.Platform.Storage;
using OBUV.ViewModels;

namespace OBUV.Views;

public partial class AddProductWindow : Window
{
    public AddProductWindow()
    {
        InitializeComponent();

        var btn = this.FindControl<Button>("SelectImageBtn");
        if (btn != null)
        {
            btn.Click += async (_, _) =>
            {
                var files = await StorageProvider.OpenFilePickerAsync(new FilePickerOpenOptions
                {
                    Title = "Выберите картинку товара",
                    AllowMultiple = false,
                    FileTypeFilter = new[] { FilePickerFileTypes.ImageAll }
                });

                if (files.Count >= 1)
                {
                    var selectedFile = files[0];
                    var fileName = selectedFile.Name;

                    // --- КОПИРУЕМ ФАЙЛ В ПАПКУ IMAGES ---
                    try
                    {
                        // Получаем реальный путь к файлу на диске
                        var localPath = selectedFile.TryGetLocalPath();
                        if (localPath != null)
                        {
                            // Формируем путь к папке images в проекте
                            var targetFolder = Path.Combine(Directory.GetCurrentDirectory(), "images");
                            
                            // Если папки нет — создаем её
                            if (!Directory.Exists(targetFolder))
                                Directory.CreateDirectory(targetFolder);

                            // Копируем файл
                            var destPath = Path.Combine(targetFolder, fileName);
                            File.Copy(localPath, destPath, overwrite: true);
                        }
                    }
                    catch (Exception ex)
                    {
                        Console.WriteLine("Ошибка копирования картинки: " + ex.Message);
                    }
                    // ------------------------------------

                    // Передаем имя файла в ViewModel
                    if (DataContext is AddProductViewModel vm)
                    {
                        vm.ImagePath = fileName;
                    }
                }
            };
        }
    }
}