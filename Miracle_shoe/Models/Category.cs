using System;
using System.Collections.Generic;

namespace Miracle_shoe.Models;

public partial class Category
{
    public int Id { get; set; }

    public string Name { get; set; } = null!;

    public virtual ICollection<UnderCategory> UnderCategories { get; set; } = new List<UnderCategory>();
}
