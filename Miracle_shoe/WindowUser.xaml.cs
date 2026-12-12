using Miracle_shoe.Models;
using System;
using System.Collections.Generic;
using System.Text;
using System.Windows;
using System.Windows.Controls;
using System.Windows.Data;
using System.Windows.Documents;
using System.Windows.Input;
using System.Windows.Media;
using System.Windows.Media.Imaging;
using System.Windows.Media.TextFormatting;
using System.Windows.Shapes;

namespace Miracle_shoe
{
    /// <summary>
    /// Логика взаимодействия для WindowUser.xaml
    /// </summary>
    public partial class WindowUser : Window
    {
        private MiracleShoeContext _db = new MiracleShoeContext();
        public WindowUser()
        {
            InitializeComponent();
            ListUser.ItemsSource = _db.Users.Where(x=>x.RuleId==3).ToList();
        }

        private void Button_Click(object sender, RoutedEventArgs e)
        {
            if (ListUser.SelectedItem is User selectUser)
            {
                var winKatalog = new Katalog(selectUser);
                this.Hide();
                winKatalog.Show();
            }
            else
            {
                MessageBox.Show("Выборите пользователя");
            }
        }

        private void Button_Click_1(object sender, RoutedEventArgs e)
        {
            var winOrder = new WindowOrders();
            this.Hide();
            winOrder.Show();
        }
    }
}
