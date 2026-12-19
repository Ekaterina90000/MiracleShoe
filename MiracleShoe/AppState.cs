using System;
using System.Collections.Generic;
using System.Linq;

namespace MiracleShoe
{
    public static class Session
    {
        public static User CurrentUser { get; private set; }

        public static bool IsLoggedIn => CurrentUser != null;
        public static event Action Changed;

        public static void Login(User user)
        {
            CurrentUser = user;
            Changed?.Invoke();
        }

        public static void Logout()
        {
            CurrentUser = null;
            Cart.Clear();
            Changed?.Invoke();
        }
    }
    public static class Cart
    {
        public static List<CartItem> Items { get; } = new List<CartItem>();

        public static int Count => Items.Count;

        public static decimal Total => Items.Sum(i => i.Total);
        public static int GetQuantity(int productId, decimal size)
        {
            return Items.Where(i => i.Product.Id == productId && i.Size == size).Sum(i => i.Quantity);
        }

        public static void Add(Product product, decimal size, int quantity)
        {
            CartItem existing = Items.FirstOrDefault(i => i.Product.Id == product.Id && i.Size == size);
            if (existing != null)
            {
                existing.Quantity += quantity;
                return;
            }

            Items.Add(new CartItem { Product = product, Size = size, Quantity = quantity, Price = product.Price });
        }

        public static void Remove(CartItem item)
        {
            Items.Remove(item);
        }

        public static void Clear()
        {
            Items.Clear();
        }
    }
}
