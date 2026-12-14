using Avalonia;
using Avalonia.Controls.ApplicationLifetimes;
using Avalonia.Markup.Xaml;
using Microsoft.EntityFrameworkCore;
using Microsoft.Extensions.DependencyInjection;
using OBUV.Entities;
using OBUV.Services;
using OBUV.ViewModels;
using OBUV.Views;

namespace OBUV;

public partial class App : Application
{
    public override void Initialize() => AvaloniaXamlLoader.Load(this);

    public override void OnFrameworkInitializationCompleted()
    {
        // Внутри метода OnFrameworkInitializationCompleted, где вы настраиваете services:

        var services = new ServiceCollection();
        
        var connStr = "Server=127.0.0.1;Port=3306;Database=ANA;User=root;Password=1234;SslMode=None;";
        
        services.AddDbContext<AnaContext>(o => o.UseMySql(connStr, ServerVersion.AutoDetect(connStr)));
        services.AddTransient<AuthService>();
        
        services.AddTransient<LoginViewModel>();
        services.AddTransient<LoginWindow>();
        services.AddTransient<MainWindowViewModel>();
        services.AddTransient<MainWindow>();
        // Внутри метода OnFrameworkInitializationCompleted, где вы настраиваете services:
services.AddTransient<CartViewModel>();
services.AddTransient<CartWindow>();
services.AddTransient<OrdersViewModel>();
services.AddTransient<OrdersWindow>();
services.AddTransient<AddProductViewModel>();
services.AddTransient<AddProductWindow>();

        var provider = services.BuildServiceProvider();

        if (ApplicationLifetime is IClassicDesktopStyleApplicationLifetime desktop)
        {
            var loginWindow = provider.GetRequiredService<LoginWindow>();
            var loginVm = provider.GetRequiredService<LoginViewModel>();
            loginWindow.DataContext = loginVm;

            loginVm.LoginSucceeded += (user) =>
            {
                var mainWindow = provider.GetRequiredService<MainWindow>();
                var mainVm = provider.GetRequiredService<MainWindowViewModel>();
                
                mainVm.SetUser(user);
                _ = mainVm.LoadProductsAsync();
                
                mainWindow.DataContext = mainVm;
                mainWindow.Show();
                loginWindow.Close();
            };

            desktop.MainWindow = loginWindow;
        }

        base.OnFrameworkInitializationCompleted();
    }
}