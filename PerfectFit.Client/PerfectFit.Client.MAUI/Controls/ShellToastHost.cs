using System.Collections.Specialized;
using Microsoft.Maui.Controls.Shapes;
using PerfectFit.Client.Core.Abstractions;
using PerfectFit.Client.MAUI.Services;

namespace PerfectFit.Client.MAUI.Controls;

public sealed class ShellToastHost : ContentView
{
    private readonly VerticalStackLayout stack;
    private IToastManager? toastManager;
    private IThemePaletteProvider? palette;

    public ShellToastHost()
    {
        InputTransparent = true;
        CascadeInputTransparent = false;
        VerticalOptions = LayoutOptions.Start;
        HorizontalOptions = LayoutOptions.Center;
        Padding = new Thickness(16, 12, 16, 0);

        stack = new VerticalStackLayout
        {
            Spacing = 8,
            MaximumWidthRequest = 460,
            InputTransparent = true
        };

        Content = stack;
        HandlerChanged += OnHandlerChanged;
    }

    private void OnHandlerChanged(object? sender, EventArgs e)
    {
        if (Handler is not null)
        {
            var services = Handler.MauiContext?.Services;

            if (services is not null && toastManager is null)
            {
                toastManager = services.GetService<IToastManager>();
                palette = services.GetService<IThemePaletteProvider>();

                palette?.PaletteChanged += OnPaletteChanged;

                if (toastManager is not null)
                {
                    toastManager.ActiveToasts.CollectionChanged += OnToastsChanged;
                    RebuildToasts();
                }
            }
        }
        else
        {
            toastManager?.ActiveToasts.CollectionChanged -= OnToastsChanged;
            toastManager = null;

            palette?.PaletteChanged -= OnPaletteChanged;
            palette = null;
        }
    }

    private void OnPaletteChanged(object? sender, EventArgs e)
    {
        RebuildToasts();
    }

    private void OnToastsChanged(object? sender, NotifyCollectionChangedEventArgs e)
    {
        RebuildToasts();
    }

    private void RebuildToasts()
    {
        stack.Children.Clear();
        if (toastManager is null || palette is null || palette.AccentRamp is not { Length: >= 2 })
        {
            return;
        }

        foreach (var toast in toastManager.ActiveToasts)
        {
            var stripeColor = toast.Kind switch
            {
                NotifierKind.Success => palette.AccentRamp[1],
                NotifierKind.Error => palette.DangerColor,
                _ => palette.ToastInfoColor
            };

            var grid = new Grid
            {
                ColumnDefinitions =
                [
                    new ColumnDefinition(new GridLength(5)),
                    new ColumnDefinition(GridLength.Star)
                ]
            };

            grid.Add(new BoxView { Color = stripeColor }, 0, 0);
            grid.Add(new Label
            {
                Text = toast.Message,
                FontSize = 13,
                TextColor = palette.PrimaryText,
                LineBreakMode = LineBreakMode.WordWrap,
                Padding = new Thickness(12, 10)
            }, 1, 0);

            var border = new Border
            {
                BackgroundColor = palette.ToastCardBackground,
                Stroke = palette.ToastCardBorder,
                StrokeThickness = 1,
                StrokeShape = new RoundRectangle { CornerRadius = 10 },
                Shadow = new Shadow
                {
                    Brush = Brush.Black,
                    Opacity = palette.IsDark ? 0.45f : 0.14f,
                    Radius = 12,
                    Offset = new Point(0, 4)
                },
                Content = grid
            };

            var toastId = toast.Id;
            var tap = new TapGestureRecognizer();
            tap.Tapped += (_, _) => toastManager?.Dismiss(toastId);
            border.GestureRecognizers.Add(tap);

            stack.Children.Add(border);
        }
    }
}
