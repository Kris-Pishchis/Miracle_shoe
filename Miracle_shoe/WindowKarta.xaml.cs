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
using System.Windows.Shapes;

namespace Miracle_shoe
{
    /// <summary>
    /// Логика взаимодействия для WindowKarta.xaml
    /// </summary>
    public partial class WindowKarta : Window
    {
        private MiracleShoeContext _db = new MiracleShoeContext();
        private User _user;
        private ProductImport _productImport;
        public WindowKarta(User user, ProductImport productImport)
        {
            InitializeComponent();
            _user = user;
            _productImport = productImport;

            if (!string.IsNullOrEmpty(_productImport.Image))
            {
                Uri imageUri = new Uri($"/Images/{_productImport.Image}", UriKind.Relative);
                ImageProd.Source = new BitmapImage(imageUri);
            }
            else
            {
                ImageProd.Source = new BitmapImage(new Uri("/Images/picture.png", UriKind.Relative));
            }


            NameProd.Text = "Карточка товара: " +productImport.Name;
            ProdacProd.Text = "Производство: " +_productImport.Prodaction.Name;
            CategoryProd.Text = "Категория: " + _productImport.UnderCategory.Name;
            PriceProd.Text = "Цена: " + _productImport.PriceWithDiscount.ToString();
            SostavProd.Text = "Состав: " + _productImport.Sostav.ToString();
            DiscrProd.Text = "Описание: " + _productImport.Discription.ToString();
            var sizes = _db.SizeImports.ToList();
            foreach (var size in sizes)
            {
                AllSizeProd.Text += size.SizeName + " ";
            }

            var sizeProd = _db.StockItemsImports.Where(x => x.Product == _productImport).ToList();
            foreach (var size in sizeProd) 
            {
                RadioButton rb = new RadioButton();

                rb.Content = size.Size?.SizeName;
                rb.Tag = size;
                rb.GroupName = "RadioContainer";
                rb.Margin = new Thickness(0, 5, 0, 5);
                RadioContainer.Children.Add(rb);
            }
        }

        private void Button_Click(object sender, RoutedEventArgs e)
        {
            this.Hide();
        }

        private void Button_Click_1(object sender, RoutedEventArgs e)
        {
            bool isSizeSelected = RadioContainer.Children.OfType<RadioButton>().Any(rb => rb.IsChecked == true);
            if (isSizeSelected)
            {
                int count = Convert.ToInt32(CountProdUser.Text);
                if (count > 0)
                {
                    CountProdUser.Text = (count - 1).ToString();
                }
                else { CountProdUser.Text = "0"; }
            }
            else
            {
                MessageBox.Show("Выбирите размер!");
            }
        }

        private void Button_Click_2(object sender, RoutedEventArgs e)
        {
            bool isSizeSelected = RadioContainer.Children.OfType<RadioButton>().Any(rb => rb.IsChecked == true);
            string selectedSizeName = RadioContainer.Children.OfType<RadioButton>().FirstOrDefault(rb => rb.IsChecked == true)?.Content?.ToString() ?? "";
            if (isSizeSelected)
            {
                int count = Convert.ToInt32(CountProdUser.Text);
                int? countSize = _db.StockItemsImports?.FirstOrDefault(x => x.Product == _productImport && x.Size.SizeName == Convert.ToDecimal(selectedSizeName))?.Count;
                if (countSize > count)
                {
                    CountProdUser.Text = (count + 1).ToString();
                }
                else 
                {
                    MessageBox.Show("К сожалению это все что есть на складе(");
                    CountProdUser.Text = countSize.ToString(); 
                }
            }
            else
            {
                MessageBox.Show("Выбирите размер!");
            }
        }

        private void Button_Click_3(object sender, RoutedEventArgs e)
        {
            var sizeSelect = RadioContainer?.Children?.OfType<RadioButton>()?.FirstOrDefault(rb => rb.IsChecked == true)?.Content;
            var selectedSize = sizeSelect as SizeImport;
            if (sizeSelect != null)
            {
                var findProdInOrd = BasketProduct.produtsInOrder.FirstOrDefault(x => x.ProductId == _productImport.Id && x.SizeId == (decimal)sizeSelect);
                if(findProdInOrd == null)
                {
                    BasketProduct.produtsInOrder.Add(new ProdutsInOrder
                    {
                        ProductId = _productImport.Id,
                        Product = _productImport,
                        Size = selectedSize,
                        SizeId = (decimal)sizeSelect,
                        Count = Convert.ToInt32(CountProdUser.Text)
                    });
                    MessageBox.Show("Товар был добавлен в корзину!");
                }
                else
                {
                    findProdInOrd.Count = findProdInOrd.Count + Convert.ToInt32(CountProdUser.Text);
                    MessageBox.Show("Товар был обновлен!");
                }
            }
            else
            {
                MessageBox.Show("Выберите размер!");
            }
        }
    }
}
