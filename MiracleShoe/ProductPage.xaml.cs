using System;
using System.Collections.Generic;
using System.Linq;
using System.Windows;
using System.Windows.Controls;
namespace MiracleShoe
{
    public partial class ProductPage : Page
    {
        private readonly Product _product;

        public ProductPage(Product product)
        {
            InitializeComponent();
            _product = product;

            ProductImage.Source = ImageConverter.Load(product.Image);
            NameText.Text = product.Name;
            CategoryText.Text = product.Category + " · " + product.Manufacturer;
            PriceText.Text = "Цена: " + product.PriceText;
            CompositionText.Text = product.CompositionLine;
            DescriptionText.Text = product.Description;

            OrderPanel.Visibility = Session.IsLoggedIn ? Visibility.Visible : Visibility.Collapsed;
        }

        private void Page_Loaded(object sender, RoutedEventArgs e)
        {
            try
            {
                List<SizeStock> sizes = Database.GetSizes(_product.Id);

                SizesText.Text = "Размерный ряд: " + string.Join(", ", sizes.Select(s => s.Size.ToString("0.#")));

                // В списке для заказа только те размеры, которые есть на склаle
                SizeBox.ItemsSource = sizes.Where(s => s.Quantity > 0).ToList();
                SizeBox.SelectedIndex = 0;
            }
            catch (Exception ex)
            {
                Dialogs.Error("Не удалось загрузить размеры товара.", ex);
            }
        }

        private void AddButton_Click(object sender, RoutedEventArgs e)
        {
            if (!(SizeBox.SelectedItem is SizeStock size))
            {
                Dialogs.Warning("Выберите размер. Если список пуст, этого товара нет в наличии.");
                return;
            }

            if (!int.TryParse(QuantityBox.Text, out int quantity) || quantity < 1)
            {
                Dialogs.Warning("Количество должно быть целым числом больше нуля.");
                QuantityBox.Focus();
                return;
            }

            int inCart = Cart.GetQuantity(_product.Id, size.Size);
            if (quantity + inCart > size.Quantity)
            {
                Dialogs.Warning("Недостаточно товара. Доступно пар: " + size.Quantity + ", в корзине уже: " + inCart + ".");
                return;
            }

            Cart.Add(_product, size.Size, quantity);
            Dialogs.Info("Товар добавлен в корзину.");
            NavigationService.Navigate(new CartPage());
        }

        private void BackButton_Click(object sender, RoutedEventArgs e)
        {
            NavigationService.Navigate(new CatalogPage());
        }
    }
}
