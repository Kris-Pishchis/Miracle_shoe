using System;
using System.Collections.Generic;

namespace Miracle_shoe.Models;

public partial class StockItemsImport
{
    public int Id { get; set; }

    public int? ProductId { get; set; }

    public decimal? SizeId { get; set; }

    public int? Count { get; set; }

    public virtual ProductImport? Product { get; set; }

    public virtual SizeImport? Size { get; set; }
}
