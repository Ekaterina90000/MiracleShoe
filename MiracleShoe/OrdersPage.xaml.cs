using System;
using System.Collections.Generic;
using System.Windows;
using System.Windows.Controls;
namespace MiracleShoe
{
    public partial class OrdersPage : Page
    {
        public Visibility StaffVisibility => Session.CurrentUser != null && Session.CurrentUser.IsStaff ? Visibility.Visible : Visibility.Collapsed;

        public OrdersPage()
        {
            InitializeComponent();
            DataContext = this;
        }

        private void Page_Loaded(object sender, RoutedEventArgs e)
        {
            LoadOrders();
        }

        private void LoadOrders()
        {
            try
            {
                List<Order> orders = Database.GetOrders();
                OrderList.ItemsSource = orders;
                EmptyText.Visibility = orders.Count == 0 ? Visibility.Visible : Visibility.Collapsed;
            }
            catch (Exception ex)
            {
                Dialogs.Error("Не удалось загрузить заказы.", ex);
            }
        }

        private void BackButton_Click(object sender, RoutedEventArgs e)
        {
            NavigationService.Navigate(new CatalogPage());
        }

        private void NewOrderButton_Click(object sender, RoutedEventArgs e)
        {
            NavigationService.Navigate(new CatalogPage());
        }

        private void DetailsButton_Click(object sender, RoutedEventArgs e)
        {
            var order = (Order)((FrameworkElement)sender).DataContext;
            NavigationService.Navigate(new OrderDetailsPage(order));
        }

        private void DeleteButton_Click(object sender, RoutedEventArgs e)
        {
            var order = (Order)((FrameworkElement)sender).DataContext;

            if (!Dialogs.Confirm("Удалить заказ №" + order.Id + " и вернуть товар на склад?"))
                return;

            try
            {
                Database.DeleteOrder(order.Id);
                LoadOrders();
            }
            catch (Exception ex)
            {
                Dialogs.Error("Не удалось удалить заказ.", ex);
            }
        }
    }
}
