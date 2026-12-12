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
using Miracle_shoe.Models;

namespace Miracle_shoe
{
    /// <summary>
    /// Interaction logic for MainWindow.xaml
    /// </summary>
    public partial class MainWindow : Window
    {
        private MiracleShoeContext _db = new MiracleShoeContext();
        
        public MainWindow()
        {
            InitializeComponent();
        }

        private void Button_Click(object sender, RoutedEventArgs e)
        {
            var findUser = _db.Users.FirstOrDefault(x => x.Login == loginUser.Text);
            if (findUser == null)
            {
                MessageBox.Show("Введен неверный логин");
            }
            else
            {
                var ruleUser = _db.RuleUsers?.FirstOrDefault(x => x.Id == findUser.RuleId)?.Name;
                NowUser.CurrentUser = findUser;
                if (ruleUser == "Менеджер" || ruleUser == "Администратор")
                {
                    var _orders = new WindowOrders();
                    this.Hide();
                    _orders.Show();
                }
                else
                {
                    var _katalog = new Katalog(findUser);
                    this.Hide();
                    _katalog.Show();
                }
            }
        }

        private void Button_Click_1(object sender, RoutedEventArgs e)
        {
            User user = null;
            var winKatolog = new Katalog(user);
            winKatolog.Show();
            this.Hide();
        }
    }
}