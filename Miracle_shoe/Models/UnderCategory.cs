using System;
using System.Collections.Generic;

namespace Miracle_shoe.Models;

public partial class UnderCategory
{
    public int Id { get; set; }

    public int? CategoryId { get; set; }

    public string? Name { get; set; }

    public virtual Category? Category { get; set; }

    public virtual ICollection<ProductImport> ProductImports { get; set; } = new List<ProductImport>();
}
