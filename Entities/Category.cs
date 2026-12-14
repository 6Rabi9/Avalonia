using System;
using System.Collections.Generic;

namespace OBUV.Entities;

public partial class Category
{
    public uint Id { get; set; }

    public string Name { get; set; } = null!;

    public virtual ICollection<Subcategory> Subcategories { get; set; } = new List<Subcategory>();
}
