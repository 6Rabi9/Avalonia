using System;
using System.Collections.Generic;

namespace OBUV.Entities;

public partial class ProductStock
{
    public uint Id { get; set; }

    public uint ProductId { get; set; }

    public float Size { get; set; }

    public uint Quantity { get; set; }

    public virtual Product Product { get; set; } = null!;
}
