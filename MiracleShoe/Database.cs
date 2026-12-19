using System.Linq;
using System;
using System.Collections.Generic;
using System.IO;
using Npgsql;

namespace MiracleShoe
{
    public static class Database
    {
        private static string ConnectionString()
        {
            string value = Environment.GetEnvironmentVariable("MIRACLESHOE_CONNECTION");
            if (!string.IsNullOrWhiteSpace(value)) return value;
            string path = Path.Combine(Environment.GetFolderPath(Environment.SpecialFolder.LocalApplicationData),
                "MiracleShoe", "connection.txt");
            if (File.Exists(path)) return File.ReadAllText(path).Trim();
            return "Host=127.0.0.1;Port=5432;Database=YP01;Username=postgres;Timeout=5"; //подключаем 
        }

        public static NpgsqlConnection Open()
        {
            var connection = new NpgsqlConnection(ConnectionString());
            connection.Open();
            return connection;
        }

        private static NpgsqlParameter Param(string name, object value)
        {
            return new NpgsqlParameter(name, value);
        }

        private static List<T> Query<T>(string sql, Func<NpgsqlDataReader, T> map, params NpgsqlParameter[] parameters)
        {
            using var connection = Open();
            using var command = new NpgsqlCommand(sql, connection);
            command.Parameters.AddRange(parameters);
            using var reader = command.ExecuteReader();
            var result = new List<T>();
            while (reader.Read()) result.Add(map(reader));
            return result;
        }

        private static int Execute(NpgsqlConnection connection, NpgsqlTransaction transaction, string sql, params NpgsqlParameter[] parameters)
        {
            using var command = new NpgsqlCommand(sql, connection, transaction);
            command.Parameters.AddRange(parameters);
            return command.ExecuteNonQuery();
        }

        private static object Scalar(NpgsqlConnection connection, NpgsqlTransaction transaction, string sql, params NpgsqlParameter[] parameters)
        {
            using var command = new NpgsqlCommand(sql, connection, transaction);
            command.Parameters.AddRange(parameters);
            return command.ExecuteScalar();
        }

        // Товары и пользователи
        
        private const decimal DiscountRate = 0.25m;

        public static List<Product> GetProducts()
        {
            const string sql = @"
                SELECT p.id_product AS id,
                       p.name AS name,
                       c.category AS category,
                       m.name AS manufacturer,
                       coalesce(p.sostav, '') AS composition,
                       coalesce(p.description, '') AS description,
                       coalesce(p.img, '') AS image,
                       p.price AS price,
                       coalesce((SELECT sum(s.available_quantity)
                                 FROM ""Stock_Items"" s
                                 WHERE s.id_product = p.id_product), 0)::int AS stock,
                       EXISTS (SELECT 1
                               FROM ""Order_contents"" oc
                               JOIN ""Orders"" o ON o.id_order = oc.id_order
                               WHERE oc.id_product = p.id_product
                                 AND o.date >= date_trunc('month', current_date) - interval '1 month'
                                 AND o.date < date_trunc('month', current_date)) AS ordered_last_month
                FROM ""Products"" p
                JOIN ""Category"" c ON c.id_category = p.id_category
                JOIN ""Manufacturer"" m ON m.id_manufacturer = p.id_manufacturer
                ORDER BY p.id_product";

            return Query(sql, r =>
            {
                decimal price = (decimal)r["price"];
                bool orderedLastMonth = (bool)r["ordered_last_month"];

                // Если за прошлый месяц заказов не было применяем скидку
                if (!orderedLastMonth)
                    price = decimal.Round(price * (1 - DiscountRate), 2, System.MidpointRounding.AwayFromZero);

                return new Product
                {
                    Id = (int)r["id"],
                    Name = (string)r["name"],
                    Category = (string)r["category"],
                    Manufacturer = (string)r["manufacturer"],
                    Composition = (string)r["composition"],
                    Description = (string)r["description"],
                    Image = (string)r["image"],
                    Price = price,
                    Stock = (int)r["stock"]
                };
            });
        }
        public static Dictionary<int, int> GetStock()
        {
            const string sql = @"
                SELECT p.id_product, coalesce(sum(s.available_quantity), 0)::int AS quantity
                FROM ""Products"" p
                LEFT JOIN ""Stock_Items"" s ON s.id_product = p.id_product
                GROUP BY p.id_product";

            var rows = Query(sql, r => new { Id = r.GetInt32(0), Quantity = r.GetInt32(1) });
            return rows.ToDictionary(row => row.Id, row => row.Quantity);
        }

        public static List<SizeStock> GetSizes(int productId)
        {
            const string sql = @"
                SELECT size, sum(available_quantity)::int AS quantity
                FROM ""Stock_Items""
                WHERE id_product = @id
                GROUP BY size
                ORDER BY size";

            return Query(sql,
                r => new SizeStock { Size = (decimal)r["size"], Quantity = (int)r["quantity"] },
                Param("id", productId));
        }

        private const string SelectUsers = @"
            SELECT id_user, login, concat_ws(' ', surname, name, patronymic) AS full_name, id_role
            FROM ""Users""";

        private static User ReadUser(NpgsqlDataReader r)
        {
            return new User
            {
                Id = (int)r["id_user"],
                Login = (string)r["login"],
                FullName = (string)r["full_name"],
                Role = (Role)(int)r["id_role"]
            };
        }
        public static User GetByLogin(string login)
        {
            List<User> users = Query(
                SelectUsers + " WHERE lower(login) = lower(@login)",
                ReadUser,
                Param("login", login));

            return users.FirstOrDefault();
        }

        public static List<User> GetUsers()
        {
            return Query(SelectUsers + " ORDER BY surname, name", ReadUser);
        }

        public static List<Order> GetOrders()
        {
            const string sql = @"
                SELECT o.id_order AS id,
                       o.date AS order_date,
                       concat_ws(' ', u.surname, u.name, u.patronymic) AS client
                FROM ""Orders"" o
                JOIN ""Users"" u ON u.id_user = o.id_user
                ORDER BY o.date DESC, o.id_order DESC";

            return Query(sql, r => new Order
            {
                Id = (int)r["id"],
                Date = r.GetDateTime(r.GetOrdinal("order_date")),
                Client = (string)r["client"]
            });
        }

        public static List<OrderItem> GetItems(int orderId)
        {
            const string sql = @"
                SELECT oc.id_order_content AS id,
                       p.name AS product,
                       m.name AS manufacturer,
                       oc.size AS size,
                       oc.""count"" AS quantity,
                       oc.unit_price AS price
                FROM ""Order_contents"" oc
                JOIN ""Products"" p ON p.id_product = oc.id_product
                JOIN ""Manufacturer"" m ON m.id_manufacturer = p.id_manufacturer
                WHERE oc.id_order = @id
                ORDER BY oc.id_order_content";

            return Query(sql, r => new OrderItem
            {
                Id = (int)r["id"],
                ProductName = (string)r["product"],
                Manufacturer = (string)r["manufacturer"],
                Size = (decimal)r["size"],
                Quantity = (int)r["quantity"],
                Price = (decimal)r["price"]
            }, Param("id", orderId));
        }
        public static int CreateOrder(int userId, IEnumerable<CartItem> items)
        {
            using (NpgsqlConnection connection = Open())
            using (NpgsqlTransaction transaction = connection.BeginTransaction())
            {
                // Блокировка нужна на один номер и счетчик их
                Execute(connection, transaction,
                    "LOCK TABLE \"Orders\", \"Order_contents\" IN EXCLUSIVE MODE");

                int orderId = (int)Scalar(connection, transaction,
                    "INSERT INTO \"Orders\" (id_order, date, id_user) " +
                    "SELECT coalesce(max(id_order), 0) + 1, current_date, @client FROM \"Orders\" " +
                    "RETURNING id_order",
                    Param("client", userId));

                int itemId = (int)Scalar(connection, transaction,
                    "SELECT coalesce(max(id_order_content), 0) + 1 FROM \"Order_contents\"");

                foreach (CartItem item in items)
                {
                    // Списываем со склада если хватает товара
                    int changed = Execute(connection, transaction,
                        "UPDATE \"Stock_Items\" SET available_quantity = available_quantity - @qty " +
                        "WHERE id_product = @product AND size = @size AND available_quantity >= @qty",
                        Param("qty", item.Quantity),
                        Param("product", item.Product.Id),
                        Param("size", item.Size));

                    if (changed == 0)
                    {
                        throw new InvalidOperationException("Недостаточно товара «" + item.Product.Name + "» размера "
                                               + item.Size.ToString("0.#") + ".\nОбновите каталог и проверьте количество.");
                    }

                    Execute(connection, transaction,
                        "INSERT INTO \"Order_contents\" (id_order_content, id_order, id_product, size, \"count\", unit_price) " +
                        "VALUES (@id, @order, @product, @size, @qty, @price)",
                        Param("id", itemId),
                        Param("order", orderId),
                        Param("product", item.Product.Id),
                        Param("size", item.Size),
                        Param("qty", item.Quantity),
                        Param("price", item.Price));

                    itemId++;
                }

                transaction.Commit();
                return orderId;
            }
        }

        public static void UpdateOrderDate(int orderId, DateTime date)
        {
            using (NpgsqlConnection connection = Open())
            {
                Execute(connection, null,
                    "UPDATE \"Orders\" SET date = @date WHERE id_order = @id",
                    Param("date", DateOnly.FromDateTime(date)),
                    Param("id", orderId));
            }
        }
        public static void RemoveOrderItem(int itemId)
        {
            using (NpgsqlConnection connection = Open())
            using (NpgsqlTransaction transaction = connection.BeginTransaction())
            {
                int productId;
                decimal size;
                int quantity;

                using (var command = new NpgsqlCommand(
                    "SELECT id_product, size, \"count\" FROM \"Order_contents\" WHERE id_order_content = @id",
                    connection, transaction))
                {
                    command.Parameters.Add(Param("id", itemId));
                    using (NpgsqlDataReader reader = command.ExecuteReader())
                    {
                        if (!reader.Read())
                            throw new InvalidOperationException("Эта позиция уже удалена. Обновите страницу.");

                        productId = reader.GetInt32(0);
                        size = reader.GetDecimal(1);
                        quantity = reader.GetInt32(2);
                    }
                }

                Execute(connection, transaction,
                    "UPDATE \"Stock_Items\" SET available_quantity = available_quantity + @qty " +
                    "WHERE id_product = @product AND size = @size",
                    Param("qty", quantity),
                    Param("product", productId),
                    Param("size", size));

                Execute(connection, transaction,
                    "DELETE FROM \"Order_contents\" WHERE id_order_content = @id",
                    Param("id", itemId));

                transaction.Commit();
            }
        }
        public static void DeleteOrder(int orderId)
        {
            using (NpgsqlConnection connection = Open())
            using (NpgsqlTransaction transaction = connection.BeginTransaction())
            {
                Execute(connection, transaction,
                    @"UPDATE ""Stock_Items"" s
                      SET available_quantity = s.available_quantity + d.total
                      FROM (SELECT id_product, size, sum(""count"")::int AS total
                            FROM ""Order_contents""
                            WHERE id_order = @id
                            GROUP BY id_product, size) d
                      WHERE s.id_product = d.id_product AND s.size = d.size",
                    Param("id", orderId));

                Execute(connection, transaction,
                    "DELETE FROM \"Order_contents\" WHERE id_order = @id",
                    Param("id", orderId));

                Execute(connection, transaction,
                    "DELETE FROM \"Orders\" WHERE id_order = @id",
                    Param("id", orderId));

                transaction.Commit();
            }
        }

    }
}

