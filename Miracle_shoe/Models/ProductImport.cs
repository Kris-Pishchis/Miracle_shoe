using System;
using System.Collections.Generic;
using System.ComponentModel.DataAnnotations.Schema;

namespace Miracle_shoe.Models;

public partial class ProductImport
{
    public int Id { get; set; }

    public int UnderCategoryId { get; set; }

    public string Image { get; set; } = null!;

    public string Name { get; set; } = null!;

    public int ProdactionId { get; set; }

    public string Discription { get; set; } = null!;

    public string Sostav { get; set; } = null!;

    public decimal Price { get; set; }

    [NotMapped]
    public decimal DiscountPercent { get; set; }//процент 
    [NotMapped]
    public decimal PriceWithDiscount => Price * (1 - DiscountPercent / 100m);

    [NotMapped]
    public bool HasDiscount => DiscountPercent > 0;

    public virtual Prodaction Prodaction { get; set; } = null!;

    public virtual ICollection<ProdutsInOrder> ProdutsInOrders { get; set; } = new List<ProdutsInOrder>();

    public virtual ICollection<StockItemsImport> StockItemsImports { get; set; } = new List<StockItemsImport>();

    public virtual UnderCategory UnderCategory { get; set; } = null!;

    public int TotalCount
    {
        get
        {
             return StockItemsImports?.Sum(x => x.Count) ?? 0;
        }
    }
    public string TotalCountString
    {
        get
        {
            int kolvo = StockItemsImports?.Sum(x => x.Count) ?? 0;
            if (kolvo <= 5)
            {
                return "Мало";
            }
            else
            {
                return "Много";
            }
        }
    }
}
