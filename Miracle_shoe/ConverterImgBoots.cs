using System;
using System.Collections.Generic;
using System.Globalization;
using System.Text;
using System.Windows.Data;
using System.Windows.Media.Imaging;


namespace Miracle_shoe
{
    internal class ConverterImgBoots : IValueConverter
    {
        public object Convert(object value, Type targetType, object parameter, CultureInfo culture)
        {
            if (value is string path)
            {
                path = path.Trim();
                return new BitmapImage(new Uri($"pack://application:,,,/Images/{path}",UriKind.Absolute));
            }
            return new BitmapImage(new Uri("pack://application:,,,/Images/picture.png", UriKind.Absolute));
        }

        public object ConvertBack(object value, Type targetType, object parameter, CultureInfo culture)
        {
            throw new NotImplementedException();
        }
    }
}
