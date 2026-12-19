using System.Windows;
using System.Windows.Threading;
namespace MiracleShoe
{
    public partial class App : Application
    {
        public App()
        {
            // Если где-то пропустили ошибку, программа не закроется, а покажет сообщение
            DispatcherUnhandledException += OnUnhandledException;
        }

        private void OnUnhandledException(object sender, DispatcherUnhandledExceptionEventArgs e)
        {
            Dialogs.Error("Произошла непредвиденная ошибка.", e.Exception);
            e.Handled = true;
        }
    }
}
