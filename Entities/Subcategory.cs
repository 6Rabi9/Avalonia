using System;
using System.Collections.Generic;

namespace OBUV.Entities;

public partial class Subcategory
{
    public uint Id { get; set; }

    public uint CategoryId { get; set; }

    public string Name { get; set; } = null!;

    public virtual Category Category { get; set; } = null!;
}
