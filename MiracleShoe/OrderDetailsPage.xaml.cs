using System;
using System.Collections.Generic;
using System.Linq;
using System.Windows;
using System.Windows.Controls;
namespace MiracleShoe
{
    public partial class OrderDetailsPage : Page
    {
        private readonly Order _order;
        private List<OrderItem> _items = new List<OrderItem>();
        public Visibility AdminVisibility => Session.CurrentUser.IsAdmin ? Visibility.Visible : Visibility.Collapsed;

        public OrderDetailsPage(Order order)
        {
            InitializeComponent();
            DataContext = this;
            _order = order;

            Title = "Состав заказа №" + order.Id;
            HeaderText.Text = "Состав заказа №" + order.Id;
            InfoText.Text = "Клиент: " + order.Client + ". Дата: " + order.Date.ToString("dd.MM.yyyy");

            DatePanel.Visibility = AdminVisibility;
            DateBox.SelectedDate = order.Date;
        }

        private void Page_Loaded(object sender, RoutedEventArgs e)
        {
            LoadItems();
        }

        private void LoadItems()
        {
            try
            {
                _items = Database.GetItems(_order.Id);
                ItemsList.ItemsSource = _items;
                TotalText.Text = "Итого: " + _items.Sum(i => i.Total).ToString("N2") + " ₽";
            }
            catch (Exception ex)
            {
                Dialogs.Error("Не удалось загрузить состав заказа.", ex);
            }
        }

        private void RemoveItemButton_Click(object sender, RoutedEventArgs e)
        {
            var item = (OrderItem)((FrameworkElement)sender).DataContext;

            if (_items.Count <= 1)
            {
                Dialogs.Warning("В заказе осталась одна позиция. Чтобы убрать её, удалите заказ целиком на странице «Заказы».");
                return;
            }

            if (!Dialogs.Confirm("Удалить позицию из заказа и вернуть товар на склад?"))
                return;

            try
            {
                Database.RemoveOrderItem(item.Id);
                LoadItems();
            }
            catch (Exception ex)
            {
                Dialogs.Error("Не удалось удалить позицию.", ex);
            }
        }

        private void SaveDateButton_Click(object sender, RoutedEventArgs e)
        {
            if (DateBox.SelectedDate == null)
            {
                Dialogs.Warning("Укажите дату заказа.");
                return;
            }

            try
            {
                Database.UpdateOrderDate(_order.Id, DateBox.SelectedDate.Value);
                Dialogs.Info("Дата заказа изменена.");
                NavigationService.Navigate(new OrdersPage());
            }
            catch (Exception ex)
            {
                Dialogs.Error("Не удалось изменить дату заказа.", ex);
            }
        }

        private void BackButton_Click(object sender, RoutedEventArgs e)
        {
            NavigationService.Navigate(new OrdersPage());
        }
    }
}
