using System;
using System.Threading.Tasks;
using CommunityToolkit.Mvvm.ComponentModel;
using CommunityToolkit.Mvvm.Input;
using OBUV.Entities;
using OBUV.Services;

namespace OBUV.ViewModels;

public partial class LoginViewModel : ObservableObject
{
    private readonly AuthService _auth;

    [ObservableProperty] private string _login = "";
    [ObservableProperty] private string _errorMessage = "";
    [ObservableProperty] private bool _isBusy;
    [RelayCommand]
private void LoginAsGuest()
{
    // Передаем null, что будет означать "Гость"
    LoginSucceeded?.Invoke(null);
}
    // Событие, которое передаст вошедшего пользователя в главное окно
    public event Action<User>? LoginSucceeded;

    public LoginViewModel(AuthService auth) => _auth = auth;

    [RelayCommand]
    private async Task LoginAsync()
    {
        ErrorMessage = "";
        if (string.IsNullOrWhiteSpace(Login))
        {
            ErrorMessage = "Введите логин";
            return;
        }

        IsBusy = true;
        try
        {
            var user = await _auth.LoginAsync(Login);
            if (user is null)
            {
                ErrorMessage = "Пользователь с таким логином не найден";
                return;
            }
            
            // Передаем пользователя дальше
            LoginSucceeded?.Invoke(user);
        }
        catch (Exception ex)
        {
            ErrorMessage = "Ошибка БД: " + ex.Message;
        }
        finally
        {
            IsBusy = false;
        }
    }
}