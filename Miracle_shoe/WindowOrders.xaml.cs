using Microsoft.EntityFrameworkCore;
using Miracle_shoe.Models;
using System;
using System.Collections.Generic;
using System.Reflection;
using System.Text;
using System.Windows;
using System.Windows.Controls;
using System.Windows.Controls.Primitives;
using System.Windows.Data;
using System.Windows.Documents;
using System.Windows.Input;
using System.Windows.Media;
using System.Windows.Media.Imaging;
using System.Windows.Shapes;
using System.Xml;

namespace Miracle_shoe
{
    /// <summary>
    /// Логика взаимодействия для WindowOrders.xaml
    /// </summary>
    public partial class WindowOrders : Window
    {
        private MiracleShoeContext _db = new MiracleShoeContext();
        public WindowOrders()
        {
            InitializeComponent();
            ListOrders.ItemsSource = _db.OrderImports.Include(x=>x.User).ToList();
            if (NowUser.CurrentUser?.Rule?.Name == "Менеджер")
            {
                DateOrderUser.IsEnabled = false;
                SaveData.Visibility = Visibility.Collapsed;
            }
        }

        private void Button_Click(object sender, RoutedEventArgs e)
        {
            var winUser = new WindowUser();
            this.Hide();
            winUser.Show();

        }

        private void ListOrders_SelectionChanged(object sender, SelectionChangedEventArgs e)
        {
            if (ListOrders.SelectedItem is OrderImport selectOrd)
            {
                DateOrderUser.SelectedDate = selectOrd.Data?.ToDateTime(TimeOnly.MinValue);
                ListProdInOrd.ItemsSource = _db.ProdutsInOrders.Where(x => x.OrderId == selectOrd.Id).Include(x => x.Product).
                    Include(x => x.Product.Prodaction).ToList().Where(x => !x.IsDeleted).ToList();
            }
        }

        private void Button_Click_1(object sender, RoutedEventArgs e)
        {
            var button = sender as Button;

            var selectedItem = button?.DataContext as ProdutsInOrder;

            if (selectedItem != null)
            {
                selectedItem.IsDeleted = true;
                _db.SaveChanges();

                if (ListOrders.SelectedItem is OrderImport selectOrd)
                {

                    ListProdInOrd.ItemsSource = _db.ProdutsInOrders.Where(x => x.OrderId == selectOrd.Id).Include(x => x.Product).
                        Include(x => x.Product.Prodaction).ToList().Where(x => !x.IsDeleted).ToList();
                }

            }
        }

        private void Button_Click_2(object sender, RoutedEventArgs e)
        {
            var winAut = new MainWindow();
            this.Hide();
            winAut.Show();
        }

        private void Button_Click_3(object sender, RoutedEventArgs e)
        {
            if (ListOrders.SelectedItem is OrderImport selectOrd)
            {
                if (DateOrderUser.SelectedDate != null)
                {
                    selectOrd.Data = DateOnly.FromDateTime(DateOrderUser.SelectedDate.Value);
                    _db.SaveChanges();
                    MessageBox.Show("Дата заказа изменена");
                }
                else
                {
                    MessageBox.Show("Выберите дату");
                }
            }
        }

        private void Button_Click_5(object sender, RoutedEventArgs e)
        {
            var button = sender as Button;

            var selectedOrder = button?.DataContext as OrderImport;

            if (selectedOrder != null)
            {
                selectedOrder.IsDeleted = true;
                _db.SaveChanges();

                if (ListOrders.SelectedItem is OrderImport selectOrd)
                {
                    ListOrders.ItemsSource = _db.OrderImports.Include(x => x.User).ToList().Where(x => !x.IsDeleted).ToList();
                    ListProdInOrd.ItemsSource = null;
                }

            }
        }

        private void DeleteOrder_Loaded(object sender, RoutedEventArgs e)
        {
            if (sender is Button btn && NowUser.CurrentUser?.Rule?.Name == "Менеджер")
            {
                btn.Visibility = Visibility.Collapsed;
            }
        }

        private void Button_Loaded(object sender, RoutedEventArgs e)
        {
            if (sender is Button btn && NowUser.CurrentUser?.Rule?.Name == "Менеджер")
            {
                btn.Visibility = Visibility.Collapsed;
            }
        }
    }
}
