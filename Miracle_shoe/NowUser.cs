using Miracle_shoe.Models;
using System;
using System.Collections.Generic;
using System.Text;

namespace Miracle_shoe
{
    internal static class NowUser
    {
        public static User? CurrentUser { get; set; } = null;
    }
}
