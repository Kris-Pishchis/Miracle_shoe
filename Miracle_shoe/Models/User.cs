using System;
using System.Collections.Generic;

namespace Miracle_shoe.Models;

public partial class User
{
    public int Id { get; set; }

    public string? Family { get; set; }

    public string? Name { get; set; }

    public string? Father { get; set; }

    public string? Login { get; set; }

    public int? RuleId { get; set; }

    public virtual ICollection<OrderImport> OrderImports { get; set; } = new List<OrderImport>();

    public virtual RuleUser? Rule { get; set; }

    public string FullName
    {
        get
        {
            return Family + " " + Name + " " + Father;
        }
    }
}
