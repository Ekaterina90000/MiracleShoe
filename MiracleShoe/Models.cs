using System;
using System.ComponentModel;

namespace MiracleShoe
{
public class Product : INotifyPropertyChanged
    {
        private const int LowStockLimit = 3;
        private const int ManyStockLimit = 5;

        public int Id { get; set; }
        public string Name { get; set; }
        public string Category { get; set; }
        public string Manufacturer { get; set; }
        public string Composition { get; set; }
        public string Description { get; set; }
        public string Image { get; set; }
        public decimal Price { get; set; }
        private int stock;

        public int Stock
        {
            get => stock;
            set
            {
                if (stock == value) return;
                stock = value;
                PropertyChanged?.Invoke(this, new PropertyChangedEventArgs(nameof(Stock)));
                PropertyChanged?.Invoke(this, new PropertyChangedEventArgs(nameof(IsLowStock)));
                PropertyChanged?.Invoke(this, new PropertyChangedEventArgs(nameof(PriceLine)));
            }
        }

        public event PropertyChangedEventHandler PropertyChanged;

        public bool IsLowStock => Stock <= LowStockLimit;

        // отображение в карточке
        public string PriceText => Price.ToString("N2") + " ₽";
        public string MakerLine => Category + "  ·  Производство: " + Manufacturer;
        public string CompositionLine => "Состав: " + Composition;
        public string PriceLine => PriceText + "   ·   В наличии: " + (Stock > ManyStockLimit ? "много" : "мало");
    }
    public enum Role
    {
        Admin = 1,
        Manager = 2,
        Client = 3
    }

    public class User
    {
        public int Id { get; set; }
        public string Login { get; set; }
        public string FullName { get; set; }
        public Role Role { get; set; }
        public bool IsStaff => Role == Role.Admin || Role == Role.Manager;

        public bool IsAdmin => Role == Role.Admin;
        public string DisplayName => FullName + " (" + Login + ")";
    }

public class Order
    {
        public int Id { get; set; }
        public DateTime Date { get; set; }
        public string Client { get; set; }

        public string Title => Id + " · " + Date.ToString("dd.MM.yyyy") + " · " + Client;
    }
    public class OrderItem
    {
        public int Id { get; set; }
        public string ProductName { get; set; }
        public string Manufacturer { get; set; }
        public decimal Size { get; set; }
        public int Quantity { get; set; }
        public decimal Price { get; set; }

        public decimal Total => Price * Quantity;

        public string Text => ProductName + " · " + Manufacturer + " · " + Size.ToString("0.#") + " · "
                              + Quantity + " пар · цена за пару " + Price.ToString("N2") + " ₽";
    }

public class CartItem
    {
        public Product Product { get; set; }
        public decimal Size { get; set; }
        public int Quantity { get; set; }
        public decimal Price { get; set; }

        public decimal Total => Price * Quantity;

        public string Text => Product.Name + " · " + Size.ToString("0.#") + " · " + Quantity + " пар · " + Total.ToString("N2") + " ₽";
    }
    public class SizeStock
    {
        public decimal Size { get; set; }
        public int Quantity { get; set; }

        public string Text => Size.ToString("0.#") + " — " + Quantity + " пар";
    }
}
