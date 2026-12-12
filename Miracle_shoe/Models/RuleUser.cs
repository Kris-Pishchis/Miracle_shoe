using System;
using System.Collections.Generic;

namespace Miracle_shoe.Models;

public partial class RuleUser
{
    public int Id { get; set; }

    public string Name { get; set; } = null!;

    public virtual ICollection<User> Users { get; set; } = new List<User>();
}
