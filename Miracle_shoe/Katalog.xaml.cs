using Microsoft.EntityFrameworkCore;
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
using System.Windows.Navigation;
using System.Windows.Shapes;

namespace Miracle_shoe
{
    /// <summary>
    /// Логика взаимодействия для Katalog.xaml
    /// </summary>
    public partial class Katalog : Window
    {
        private MiracleShoeContext _db = new MiracleShoeContext();
      
        private List<ProductImport> _baseProductList;
        private User _user;
        public Katalog(User user)
        {
            InitializeComponent();

            _user = user;
            if (user != null)
            {
                NameUser.Content = $"{_user.Family} {_user.Name} {_user.Father}";
            }
            else
            {
                NameUser.Content = "Гость";
                ListProduct.SelectedItem = null;
                labelCost.Visibility = Visibility.Hidden;
                ListPrice.Visibility = Visibility.Hidden;
                LabelCategory.Visibility = Visibility.Hidden;
                ListCategory.Visibility = Visibility.Hidden;
                FindNameDis.Visibility = Visibility.Hidden;
                BasketBtn.Visibility = Visibility.Hidden;
            }
            _baseProductList = CreateProductList();
            ListProduct.ItemsSource = _baseProductList;

            var newCat = new Category
            {
                Id = -1,
                Name = "Все категории"
            };

            var categ = _db.Categories.ToList();

            categ.Insert(0, newCat);

            ListCategory.ItemsSource = categ;
        }

        private List<ProductImport> CreateProductList()
        {
            ListCategory.ItemsSource = _db.Categories.ToList();
            var productsList = _db.ProductImports.Include(x => x.Prodaction).Include(x => x.UnderCategory).ThenInclude(x => x.Category).Include(x => x.StockItemsImports).Include(x => x.ProdutsInOrders)
                .ToList();

            var prInOr = _db.ProdutsInOrders.Include(x => x.Order).Where(x => x.Order.Data <= DateOnly.FromDateTime(DateTime.Today.AddMonths(-1))).ToList();

            List<ProductImport> resultList = new List<ProductImport>();

            foreach (var item in productsList)
            {
                if (prInOr.Any(x => x.ProductId == item.Id))
                {
                    item.DiscountPercent = 25;
                }
                resultList.Add(item);
            }

            return resultList;
        }

        private void ComboBox_SelectionChanged(object sender, SelectionChangedEventArgs e)
        {
            AllFilter();
        }

        private void Button_Click(object sender, RoutedEventArgs e)
        {
            var win = new MainWindow();
            if (BasketProduct.produtsInOrder.Count > 0)
            {
                var result = MessageBox.Show(
                    "Вы уверены, что хотите выйти?\nВсе товары, которые есть в корзине, будут удалены.",
                    "Подтверждение выхода",
                    MessageBoxButton.YesNo,
                    MessageBoxImage.Warning);

                if (result == MessageBoxResult.Yes)
                {
                    BasketProduct.produtsInOrder.Clear();
                    win.Show();
                    this.Hide();
                }
            }
            else
            {
                win.Show();
                this.Hide();
            }
            
        }

        private void ListProduct_SelectionChanged(object sender, SelectionChangedEventArgs e)
        {
            if(_user == null)
            {
                ListProduct.SelectedItem = null;
                return;
            }
            if(ListProduct.SelectedItem is ProductImport product)
            {
                var winKart = new WindowKarta(_user,product);
                winKart.Show();
            }
            else
            {
                MessageBox.Show("Ужас");
            }
        }

        private void ComboBox_SelectionChanged_1(object sender, SelectionChangedEventArgs e)
        {
            AllFilter();
        }

        private void TextBox_TextChanged(object sender, TextChangedEventArgs e)
        {
            AllFilter();
        }
        private void AllFilter()
        {

            var list = _baseProductList;
            string text = FindNameDis.Text.Trim().ToLower();

            if(ListPrice.SelectedItem is ComboBoxItem listPrice)
            {
                string select = listPrice?.Content?.ToString() ?? "";
                if (select == "По возрастанию")
                {
                    list = list.OrderBy(x => x.Price).ToList();
                }
                else if (select == "По убыванию")
                {
                    list = list.OrderByDescending(x => x.Price).ToList();
                }
            }

            if(ListCategory.SelectedItem is Category listCat)
            { 
                if (listCat.Name != "Все категории")
                {
                    list = list.Where(x => x.UnderCategory.Category == listCat).ToList();
                }
            }

            if (!(string.IsNullOrWhiteSpace(text)))
            {
                list = list.Where(x => x.Name.Trim().ToLower().Contains(text) ||
                x.Discription.Trim().ToLower().Contains(text)).ToList();
            }

            ListProduct.ItemsSource = list;
        }

        private void Button_Click_1(object sender, RoutedEventArgs e)
        {
            var winBasket = new WindowBasket(_user);
            this.Hide();
            winBasket.Show();
        }
    }
}
