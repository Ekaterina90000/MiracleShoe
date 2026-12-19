using System;
using System.Collections.Generic;
using System.Globalization;
using System.Windows;
using System.Windows.Data;
using System.Windows.Media.Imaging;

namespace MiracleShoe
{
    public class ImageConverter : IValueConverter
    {
        private const string PlaceholderName = "picture.png";

        private static readonly Dictionary<string, BitmapImage> Cache = new Dictionary<string, BitmapImage>();

        public object Convert(object value, Type targetType, object parameter, CultureInfo culture)
        {
            return Load(value as string);
        }

        public object ConvertBack(object value, Type targetType, object parameter, CultureInfo culture)
        {
            throw new NotSupportedException();
        }

        public static BitmapImage Load(string fileName)
        {
            if (!string.IsNullOrWhiteSpace(fileName))
            {
                BitmapImage image = LoadFromAssets(fileName);
                if (image != null)
                    return image;
            }

            return LoadFromAssets(PlaceholderName);
        }

        private static BitmapImage LoadFromAssets(string fileName)
        {
            if (Cache.TryGetValue(fileName, out BitmapImage cached))
                return cached;

            try
            {
                Uri uri = new Uri("/MiracleShoe;component/Assets/" + Uri.EscapeDataString(fileName), UriKind.Relative);
                var resource = Application.GetResourceStream(uri);
                if (resource == null)
                    return null;

                using (var stream = resource.Stream)
                {
                    var image = new BitmapImage();
                    image.BeginInit();
                    image.CacheOption = BitmapCacheOption.OnLoad;
                    image.StreamSource = stream;
                    image.EndInit();
                    image.Freeze();
                    Cache[fileName] = image;
                    return image;
                }
            }
            catch
            {
                //это при повреждении возникает
                return null;
            }
        }
    }
}
