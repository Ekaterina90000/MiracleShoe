using System;
using System.Collections.Generic;
using System.Linq;
using System.Windows;
using System.Windows.Controls;
using System.Windows.Input;
using System.Windows.Threading;
using System.Threading.Tasks;
namespace MiracleShoe
{
    public partial class CatalogPage : Page
    {
        private const string AllCategories = "Все категории";

        private List<Product> _products = new List<Product>();

        // ыильтры
        private bool _ready;
        private bool _refreshing;
        private readonly DispatcherTimer stockTimer = new DispatcherTimer();

        public CatalogPage()
        {
            InitializeComponent();

            // гость только смотрит 
            Visibility forUsers = Session.IsLoggedIn ? Visibility.Visible : Visibility.Collapsed;
            ButtonsPanel.Visibility = forUsers;
            FilterPanel.Visibility = forUsers;

            if (Session.IsLoggedIn)
            {
                CartButton.Content = "Корзина (" + Cart.Count + ")";
                OrdersButton.Visibility = Session.CurrentUser.IsStaff ? Visibility.Visible : Visibility.Collapsed;
            }

            stockTimer.Interval = TimeSpan.FromSeconds(5);
            stockTimer.Tick += RefreshStock;
            Unloaded += (_, _) => stockTimer.Stop();
            _ready = true;
        }

        private void Page_Loaded(object sender, RoutedEventArgs e)
        {
            LoadProducts();
            stockTimer.Start();
        }

        private async void RefreshStock(object sender, EventArgs e)
        {
            if (_refreshing || !IsLoaded) return;
            _refreshing = true;
            try
            {
                // запросы в фоне
                var stock = await Task.Run(() => Database.GetStock());
                if (!IsLoaded) return;

                foreach (Product product in _products)
                {
                    if (stock.TryGetValue(product.Id, out int quantity))
                        product.Stock = quantity;
                }
            }
            catch (Exception)
            {
                // будет повторять заброс будет пусто
            }
            finally
            {
                _refreshing = false;
            }
        }

        private void LoadProducts()
        {
            try
            {
                _products = Database.GetProducts();
                ErrorPanel.Visibility = Visibility.Collapsed;

                var categories = _products.Select(p => p.Category).Distinct().OrderBy(c => c).ToList();
                categories.Insert(0, AllCategories);
                CategoryBox.ItemsSource = categories;
                CategoryBox.SelectedIndex = 0;

                ShowProducts();
            }
            catch (Exception ex)
            {
                ProductList.ItemsSource = null;
                ErrorPanel.Visibility = Visibility.Visible;
                Dialogs.Error("Не удалось загрузить каталог.", ex);
            }
        }
        private void ShowProducts()
        {
            IEnumerable<Product> list = _products;

            if (Session.IsLoggedIn)
            {
                string text = SearchBox.Text.Trim();
                if (text != "")
                {
                    list = list.Where(p => p.Name.Contains(text, StringComparison.CurrentCultureIgnoreCase)
                                        || p.Description.Contains(text, StringComparison.CurrentCultureIgnoreCase));
                }

                if (CategoryBox.SelectedIndex > 0)
                {
                    string category = (string)CategoryBox.SelectedItem;
                    list = list.Where(p => p.Category == category);
                }

                if (SortBox.SelectedIndex == 1)
                    list = list.OrderBy(p => p.Price);
                else if (SortBox.SelectedIndex == 2)
                    list = list.OrderByDescending(p => p.Price);
            }

            List<Product> result = list.ToList();
            ProductList.ItemsSource = result;

            // Ничего не найдено ошибка
            bool loaded = ErrorPanel.Visibility != Visibility.Visible;
            EmptyText.Visibility = (loaded && result.Count == 0) ? Visibility.Visible : Visibility.Collapsed;
        }

        private void Filter_Changed(object sender, EventArgs e)
        {
            if (_ready)
                ShowProducts();
        }

        private void ProductCard_Click(object sender, MouseButtonEventArgs e)
        {
            if (((FrameworkElement)sender).DataContext is Product product)
                NavigationService.Navigate(new ProductPage(product));
        }

        private void CartButton_Click(object sender, RoutedEventArgs e)
        {
            NavigationService.Navigate(new CartPage());
        }

        private void OrdersButton_Click(object sender, RoutedEventArgs e)
        {
            NavigationService.Navigate(new OrdersPage());
        }

        private void RetryButton_Click(object sender, RoutedEventArgs e)
        {
            LoadProducts();
        }
    }
}
