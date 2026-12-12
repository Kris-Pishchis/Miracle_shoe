using Miracle_shoe.Models;
using System;
using System.Collections;
using System.Collections.Generic;
using System.Text;
using System.Windows;
using System.Windows.Controls;
using System.Windows.Data;
using System.Windows.Documents;
using System.Windows.Input;
using System.Windows.Media;
using System.Windows.Media.Imaging;
using System.Windows.Shapes;

namespace Miracle_shoe
{
    /// <summary>
    /// Логика взаимодействия для WindowBasket.xaml
    /// </summary>
    public partial class WindowBasket : Window
    {
        private MiracleShoeContext _db = new MiracleShoeContext();
        private User _user;
        private List<ProdutsInOrder> list = BasketProduct.produtsInOrder.ToList();
        public WindowBasket(User user)
        {
            InitializeComponent();
            ListProductBasket.ItemsSource = BasketProduct.produtsInOrder.ToList();
            _user = user;
            decimal? sum = 0;
            foreach (var u in list)
            {
                sum += u.TotalPrice;
            }
            ItogoSumProdInBasket.Text = "Итого: " + $"{sum:N2} руб.";
        }


        private void Button_Click(object sender, RoutedEventArgs e)
        {
            var winKatalog = new Katalog(_user);
            this.Hide();
            winKatalog.Show();
        }

        private void Button_Click_1(object sender, RoutedEventArgs e)
        {
            BasketProduct.produtsInOrder.Clear();
            ListProductBasket.ItemsSource = BasketProduct.produtsInOrder.ToList();
        }

        private void Button_Click_2(object sender, RoutedEventArgs e)
        {
            if (ListProductBasket.Items.Count > 0)
            {
                try
                {
                    var newOrder = new OrderImport
                    {
                        Data = DateOnly.FromDateTime(DateTime.Now),
                        UserId = _user.Id,
                    };
                    _db.OrderImports.Add(newOrder);

                    foreach (var item in list)
                    {
                        var stockItem = _db.StockItemsImports.FirstOrDefault(x => x.ProductId == item.ProductId && x.SizeId == item.SizeId);
                        if (stockItem != null)
                        {
                            stockItem.Count -= item.Count;
                        }
                        var newProdInOrd = new ProdutsInOrder
                        {
                            Order = newOrder,
                            ProductId = item.ProductId,
                            SizeId = item.SizeId,
                            Count = item.Count,
                            Price = item.Product?.PriceWithDiscount,
                        };
                        _db.ProdutsInOrders.Add(newProdInOrd);
                    }
                    _db.SaveChanges();
                    BasketProduct.produtsInOrder.Clear();
                    MessageBox.Show("Заказ успешно оформлен!");
                }
                catch(Exception ex)
                {
                    MessageBox.Show(ex.InnerException?.Message ?? ex.Message);
                }
            }
            else
            {
                MessageBox.Show("Выбирите товары! Список товаров пуст!");
            }
        }
    }
}
