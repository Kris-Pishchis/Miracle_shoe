using System;
using System.Collections.Generic;

namespace Miracle_shoe.Models;

public partial class Prodaction
{
    public int Id { get; set; }

    public string Name { get; set; } = null!;

    public virtual ICollection<ProductImport> ProductImports { get; set; } = new List<ProductImport>();
}
