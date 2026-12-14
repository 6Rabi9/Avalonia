using System;
using System.Collections.Generic;

namespace OBUV.Entities;

public partial class Order
{
    public uint Id { get; set; }

    public uint OrderNumber { get; set; }

    public DateTime OrderDate { get; set; }

    public string Name { get; set; } = null!;

    public uint? UserId { get; set; }

    public decimal Total { get; set; }

    public virtual ICollection<OrderItem> OrderItems { get; set; } = new List<OrderItem>();

    public virtual User? User { get; set; }
}
