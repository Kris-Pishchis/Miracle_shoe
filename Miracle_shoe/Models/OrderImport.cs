using System;
using System.Collections.Generic;
using System.ComponentModel;
using System.ComponentModel.DataAnnotations.Schema;

namespace Miracle_shoe.Models;

public partial class OrderImport
{
    public int Id { get; set; }

    public DateOnly? Data { get; set; }

    public int? UserId { get; set; }

    [NotMapped]
    public bool IsDeleted { get; set; }

    public virtual ICollection<ProdutsInOrder> ProdutsInOrders { get; set; } = new List<ProdutsInOrder>();

    public virtual User? User { get; set; }
}
