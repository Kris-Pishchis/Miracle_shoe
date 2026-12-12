using System;
using System.Collections.Generic;

namespace Miracle_shoe.Models;

public partial class SizeImport
{
    public decimal SizeName { get; set; }

    public virtual ICollection<ProdutsInOrder> ProdutsInOrders { get; set; } = new List<ProdutsInOrder>();

    public virtual ICollection<StockItemsImport> StockItemsImports { get; set; } = new List<StockItemsImport>();
}
