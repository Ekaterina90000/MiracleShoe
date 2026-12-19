using System.Windows;
using System.Windows.Controls;
using System.Windows.Navigation;
namespace MiracleShoe
{
    public partial class MainWindow : Window
    {
        public MainWindow()
        {
            InitializeComponent();

            Session.Changed += ShowUser;
            MainFrame.Navigated += MainFrame_Navigated;
            ShowUser();
        }

        private void Window_Loaded(object sender, RoutedEventArgs e)
        {
            MainFrame.Navigate(new CatalogPage());
        }
        private void ShowUser()
        {
            UserText.Text = Session.IsLoggedIn ? Session.CurrentUser.FullName : "Гость";
            LoginButton.Content = Session.IsLoggedIn ? "Выйти" : "Войти";
        }
        private void MainFrame_Navigated(object sender, NavigationEventArgs e)
        {
            if (e.Content is Page page)
                Title = "Чудо Обувь — " + page.Title;
        }

        private void LoginButton_Click(object sender, RoutedEventArgs e)
        {
            if (!Session.IsLoggedIn)
            {
                MainFrame.Navigate(new LoginPage());
                return;
            }

            if (Cart.Count > 0 && !Dialogs.Confirm("В корзине есть товары. Выйти и очистить корзину?"))
                return;

            Session.Logout();
            MainFrame.Navigate(new CatalogPage());
        }
    }
}
