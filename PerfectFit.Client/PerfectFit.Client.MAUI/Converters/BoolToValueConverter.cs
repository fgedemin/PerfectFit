using System.Globalization;

namespace PerfectFit.Client.MAUI.Converters;

public class BoolToValueConverter<T> : IValueConverter
{
    public T? TrueValue { get; set; }
    public T? FalseValue { get; set; }

    public object? Convert(object? value, Type targetType, object? parameter, CultureInfo culture)
    {
        return value is true ? TrueValue : FalseValue;
    }

    public object? ConvertBack(object? value, Type targetType, object? parameter, CultureInfo culture)
    {
        return value is T t && EqualityComparer<T>.Default.Equals(t, TrueValue);
    }
}
