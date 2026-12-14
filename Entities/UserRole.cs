using System;
using System.Collections.Generic;

namespace OBUV.Entities;

public partial class UserRole
{
    public uint Id { get; set; }

    public string Role { get; set; } = null!;

    public virtual ICollection<User> Users { get; set; } = new List<User>();
}
