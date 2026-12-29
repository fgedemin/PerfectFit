using PerfectFit.Client.MAUI.Services;

namespace PerfectFit.Client.MAUI.Controls;

public sealed class StarRatingControl : HorizontalStackLayout
{
    private const string FilledStar = "★";
    private const string EmptyStar = "☆";

    public static readonly BindableProperty RatingProperty =
        BindableProperty.Create(nameof(Rating), typeof(int), typeof(StarRatingControl), 5, BindingMode.TwoWay, propertyChanged: (b, _, _) => ((StarRatingControl)b).UpdateStars());

    public static readonly BindableProperty MaximumProperty =
        BindableProperty.Create(nameof(Maximum), typeof(int), typeof(StarRatingControl), 5, propertyChanged: (b, _, _) => ((StarRatingControl)b).BuildStars());

    private IThemePaletteProvider? palette;

    public int Rating
    {
        get => (int)GetValue(RatingProperty);
        set => SetValue(RatingProperty, Math.Clamp(value, 1, Math.Max(1, Maximum)));
    }

    public int Maximum
    {
        get => (int)GetValue(MaximumProperty);
        set => SetValue(MaximumProperty, Math.Max(1, value));
    }

    public StarRatingControl()
    {
        Spacing = 10;
        HorizontalOptions = LayoutOptions.Center;
        BuildStars();
        HandlerChanged += OnHandlerChanged;
    }

    private void OnHandlerChanged(object? sender, EventArgs e)
    {
        if (Handler is not null)
        {
            var services = Handler.MauiContext?.Services;

            if (services is not null && palette is null)
            {
                palette = services.GetService<IThemePaletteProvider>();

                if (palette is not null)
                {
                    palette.PaletteChanged += OnPaletteChanged;
                    UpdateStars();
                }
            }
        }
        else
        {
            palette?.PaletteChanged -= OnPaletteChanged;
            palette = null;
        }
    }

    private void OnPaletteChanged(object? sender, EventArgs e)
    {
        UpdateStars();
    }

    private void BuildStars()
    {
        Children.Clear();
        for (var i = 1; i <= Maximum; i++)
        {
            var starValue = i;

            var label = new Label
            {
                FontSize = 36,
                Padding = new Thickness(4),
                HorizontalTextAlignment = TextAlignment.Center,
                VerticalTextAlignment = TextAlignment.Center
            };

            var tap = new TapGestureRecognizer();
            tap.Tapped += (_, _) => Rating = starValue;
            label.GestureRecognizers.Add(tap);

            Children.Add(label);
        }

        UpdateStars();
    }

    private void UpdateStars()
    {
        if (palette is null || palette.AccentRamp is not { Length: >= 4 })
        {
            return;
        }

        var activeColor = palette.IsDark ? palette.AccentRamp[3] : palette.AccentRamp[1];

        for (var i = 0; i < Children.Count; i++)
        {
            if (Children[i] is Label label)
            {
                var filled = (i + 1) <= Rating;
                label.Text = filled ? FilledStar : EmptyStar;
                label.TextColor = filled ? activeColor : palette.InactiveStarColor;
            }
        }
    }
}
