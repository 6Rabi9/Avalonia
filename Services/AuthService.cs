using System.Threading.Tasks;
using Microsoft.EntityFrameworkCore;
using OBUV.Entities;

namespace OBUV.Services;

public class AuthService
{
    private readonly AnaContext _db;

    public AuthService(AnaContext db) => _db = db;

    // Ищем пользователя только по логину
    public async Task<User?> LoginAsync(string login)
    {
        return await _db.Users
            .Include(u => u.Role) // Подтягиваем роль (проверьте название навигационного свойства в User.cs)
            .FirstOrDefaultAsync(u => u.Login == login);
    }
}