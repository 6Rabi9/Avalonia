using System;
using System.Collections.Generic;

namespace OBUV.Entities;

public partial class User
{
    public uint Id { get; set; }

    public string Lastname { get; set; } = null!;

    public string Firstname { get; set; } = null!;

    public string? Middlename { get; set; }

    public string Login { get; set; } = null!;

    public uint RoleId { get; set; }

    public virtual ICollection<Order> Orders { get; set; } = new List<Order>();

    public virtual UserRole Role { get; set; } = null!;
}
