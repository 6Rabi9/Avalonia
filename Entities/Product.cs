using System;
using System.Collections.Generic;

namespace OBUV.Entities;

public partial class Product
{
    public uint Id { get; set; }

    public uint CategoryId { get; set; }

    public uint SubcategoryId { get; set; }

    public uint ManufactureId { get; set; }

    public string Image { get; set; } = null!;

    public string Name { get; set; } = null!;

    public string? Description { get; set; }

    public string? Composition { get; set; }

    public decimal Price { get; set; }

    public string? SizeRange { get; set; }

    public virtual ICollection<OrderItem> OrderItems { get; set; } = new List<OrderItem>();

    public virtual ICollection<ProductStock> ProductStocks { get; set; } = new List<ProductStock>();
}
