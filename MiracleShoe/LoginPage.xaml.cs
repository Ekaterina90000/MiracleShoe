using System;
using System.Windows;
using System.Windows.Controls;
namespace MiracleShoe
{
    public partial class LoginPage : Page
    {
        public LoginPage()
        {
            InitializeComponent();
        }

        private void Page_Loaded(object sender, RoutedEventArgs e)
        {
            try
            {
                LoginBox.ItemsSource = Database.GetUsers();
                LoginBox.SelectedIndex = 0;
                LoginBox.Focus();
            }
            catch (Exception ex)
            {
                Dialogs.Error("Не удалось загрузить пользователей.", ex);
            }
        }

        private void LoginButton_Click(object sender, RoutedEventArgs e)
        {
            if (!(LoginBox.SelectedItem is User selected))
            {
                Dialogs.Warning("Выберите логин пользователя.");
                return;
            }

            string login = selected.Login;
            try
            {
                User user = Database.GetByLogin(login);
                if (user == null)
                {
                    Dialogs.Warning("Пользователь с логином «" + login + "» не найден.");
                    LoginBox.Focus();
                    return;
                }

                Session.Login(user);
                NavigationService.Navigate(new CatalogPage());
            }
            catch (Exception ex)
            {
                Dialogs.Error("Не удалось выполнить вход.", ex);
            }
        }

        private void BackButton_Click(object sender, RoutedEventArgs e)
        {
            NavigationService.Navigate(new CatalogPage());
        }
    }
}
