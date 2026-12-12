using System;
using System.Collections.Generic;
using System.ComponentModel.DataAnnotations.Schema;

namespace Miracle_shoe.Models;

public partial class ProdutsInOrder
{
    public int Id { get; set; }

    public int? OrderId { get; set; }

    public int? ProductId { get; set; }

    public decimal? SizeId { get; set; }

    public int? Count { get; set; }

    public decimal? Price { get; set; }

    public virtual OrderImport? Order { get; set; }

    public virtual ProductImport? Product { get; set; }

    public virtual SizeImport? Size { get; set; }

    [NotMapped]
    public bool IsDeleted { get; set; }

    public decimal? TotalPrice
    {
        get
        {
            return Price * Count;
        }
    }
}
