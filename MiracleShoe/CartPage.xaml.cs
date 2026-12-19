using System;
using System.Collections.Generic;
using System.Linq;
using System.Windows;
using System.Windows.Controls;
namespace MiracleShoe
{
    public partial class CartPage : Page
    {
        public CartPage()
        {
            InitializeComponent();
        }

        private void Page_Loaded(object sender, RoutedEventArgs e)
        {
            ShowCart();
            LoadClients();
        }
        private void ShowCart()
        {
            CartList.ItemsSource = null;
            CartList.ItemsSource = Cart.Items.ToList();

            bool hasItems = Cart.Count > 0;
            EmptyText.Visibility = hasItems ? Visibility.Collapsed : Visibility.Visible;
            TotalText.Visibility = hasItems ? Visibility.Visible : Visibility.Collapsed;
            CancelButton.Visibility = hasItems ? Visibility.Visible : Visibility.Collapsed;
            OrderButton.Visibility = hasItems ? Visibility.Visible : Visibility.Collapsed;

            TotalText.Text = "Итого: " + Cart.Total.ToString("N2") + " ₽";
        }
        private void LoadClients()
        {
            if (!Session.CurrentUser.IsStaff)
                return;

            try
            {
                List<User> users = Database.GetUsers();
                ClientBox.ItemsSource = users;
                ClientBox.SelectedItem = users.FirstOrDefault(u => u.Id == Session.CurrentUser.Id);
                ClientPanel.Visibility = Visibility.Visible;
            }
            catch (Exception ex)
            {
                Dialogs.Error("Не удалось загрузить список клиентов.", ex);
            }
        }

        private void RemoveButton_Click(object sender, RoutedEventArgs e)
        {
            var item = (CartItem)((FrameworkElement)sender).DataContext;
            Cart.Remove(item);
            ShowCart();
        }

        private void BackButton_Click(object sender, RoutedEventArgs e)
        {
            NavigationService.Navigate(new CatalogPage());
        }

        private void CancelButton_Click(object sender, RoutedEventArgs e)
        {
            if (!Dialogs.Confirm("Очистить корзину?"))
                return;

            Cart.Clear();
            NavigationService.Navigate(new CatalogPage());
        }

        private void OrderButton_Click(object sender, RoutedEventArgs e)
        {
            int clientId = Session.CurrentUser.Id;

            if (Session.CurrentUser.IsStaff)
            {
                if (!(ClientBox.SelectedItem is User client))
                {
                    Dialogs.Warning("Выберите клиента, на которого оформляется заказ.");
                    return;
                }
                clientId = client.Id;
            }

            if (!Dialogs.Confirm("Подтвердить заказ?"))
                return;

            try
            {
                int orderId = Database.CreateOrder(clientId, Cart.Items.ToList());
                Cart.Clear();
                Dialogs.Info("Заказ №" + orderId + " успешно оформлен.");
                NavigationService.Navigate(new CatalogPage());
            }
            catch (Exception ex)
            {
                Dialogs.Error("Не удалось оформить заказ.", ex);
            }
        }
    }
}
