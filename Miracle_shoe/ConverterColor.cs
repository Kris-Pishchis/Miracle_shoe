using System;
using System.Collections.Generic;
using System.Globalization;
using System.Text;
using System.Windows.Data;
using System.Windows.Media;

namespace Miracle_shoe
{
    public class ConverterColor : IValueConverter
    {
        private SolidColorBrush color = (SolidColorBrush)new BrushConverter().ConvertFromString("#FF8888");
        public object Convert(object value, Type targetType, object parameter, CultureInfo culture)
        {
            if(value is int count)
            {
                if(count <= 3)
                {
                    return color;
                }
            }
            return Brushes.Transparent;
        }

        public object ConvertBack(object value, Type targetType, object parameter, CultureInfo culture)
        {
            throw new NotImplementedException();
        }
    }
}
