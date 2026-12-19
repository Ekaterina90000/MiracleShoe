using System;
using System.Windows;
using Npgsql;

namespace MiracleShoe
{
    public static class Dialogs
    {
        public static void Info(string text) => MessageBox.Show(text, "Информация", MessageBoxButton.OK, MessageBoxImage.Information);
        public static void Warning(string text) => MessageBox.Show(text, "Внимание", MessageBoxButton.OK, MessageBoxImage.Warning);
        public static bool Confirm(string text) => MessageBox.Show(text, "Подтверждение", MessageBoxButton.YesNo, MessageBoxImage.Question) == MessageBoxResult.Yes;

        public static void Error(string action, Exception error)
        {
            string message = error is NpgsqlException
                ? "Проверьте подключение к PostgreSQL и настройки базы."
                : error.Message;
            MessageBox.Show(action + "\n" + message, "Ошибка", MessageBoxButton.OK, MessageBoxImage.Error);
        }
    }
}
