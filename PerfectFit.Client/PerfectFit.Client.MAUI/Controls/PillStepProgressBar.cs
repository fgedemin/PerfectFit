using Microsoft.Maui.Controls.Shapes;
using PerfectFit.Client.MAUI.Services;

namespace PerfectFit.Client.MAUI.Controls;

public sealed class PillStepProgressBar : Grid
{
    public static readonly BindableProperty CompletedStepsProperty =
        BindableProperty.Create(nameof(CompletedSteps), typeof(int), typeof(PillStepProgressBar), 0, propertyChanged: (b, _, _) => ((PillStepProgressBar)b).Rebuild());

    public static readonly BindableProperty TotalStepsProperty =
        BindableProperty.Create(nameof(TotalSteps), typeof(int), typeof(PillStepProgressBar), 4, propertyChanged: (b, _, _) => ((PillStepProgressBar)b).Rebuild());

    private IThemePaletteProvider? palette;

    public int CompletedSteps
    {
        get => (int)GetValue(CompletedStepsProperty);
        set => SetValue(CompletedStepsProperty, value);
    }

    public int TotalSteps
    {
        get => (int)GetValue(TotalStepsProperty);
        set => SetValue(TotalStepsProperty, value);
    }

    public PillStepProgressBar()
    {
        ColumnSpacing = 6;
        HeightRequest = 10;
        Rebuild();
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
                    Rebuild();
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
        Rebuild();
    }

    private void Rebuild()
    {
        Children.Clear();
        ColumnDefinitions.Clear();

        if (palette is null || palette.AccentRamp is not { Length: >= 4 })
        {
            return;
        }

        var rawTotal = int.Max(1, TotalSteps);
        var rawDone = int.Clamp(CompletedSteps, 0, rawTotal);
        var pills = int.Min(rawTotal, 50);
        var done = rawDone == rawTotal ? pills : (int)((long)rawDone * pills / rawTotal);
        ColumnSpacing = pills > 20 ? 3 : 6;

        var ramp = palette.AccentRamp;

        for (var i = 0; i < pills; i++)
        {
            ColumnDefinitions.Add(new ColumnDefinition(GridLength.Star));

            Color fill;

            if (i < done)
            {
                var frac = pills == 1 ? 1f : (float)i / (pills - 1);
                fill = frac < 0.34f ? ramp[0] : (frac < 0.67f ? ramp[1] : (palette.IsDark ? ramp[3] : ramp[2]));
            }
            else
            {
                fill = palette.CardBorder;
            }

            var pill = new Border
            {
                BackgroundColor = fill,
                StrokeThickness = 0,
                StrokeShape = new RoundRectangle { CornerRadius = 999 },
                HeightRequest = 10
            };

            this.Add(pill, i, 0);
        }
    }
}
