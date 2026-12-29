using System.Collections.Specialized;
using Microsoft.Maui.Controls.Shapes;
using PerfectFit.Client.Core.Abstractions;
using PerfectFit.Client.MAUI.Services;

namespace PerfectFit.Client.MAUI.Controls;

public sealed class ShellToastHost : ContentView
{
    private readonly VerticalStackLayout stack;
    private readonly Dictionary<Guid, Border> toastViews = [];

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
        Loaded += OnLoaded;
        Unloaded += OnUnloaded;
    }

    private void OnLoaded(object? sender, EventArgs e)
    {
        var services = Handler?.MauiContext?.Services;
        
        if (services is null || toastManager is not null)
        {
            return;
        }

        toastManager = services.GetService<IToastManager>();
        palette = services.GetService<IThemePaletteProvider>();

        palette?.PaletteChanged += OnPaletteChanged;

        if (toastManager is not null)
        {
            toastManager.ActiveToasts.CollectionChanged += OnToastsChanged;
            RebuildToasts();
        }
    }

    private void OnUnloaded(object? sender, EventArgs e)
    {
        toastManager?.ActiveToasts.CollectionChanged -= OnToastsChanged;
        toastManager = null;

        palette?.PaletteChanged -= OnPaletteChanged;
        palette = null;

        toastViews.Clear();
    }

    private void OnPaletteChanged(object? sender, EventArgs e)
    {
        RebuildToasts();
    }

    private void OnToastsChanged(object? sender, NotifyCollectionChangedEventArgs e)
    {
        if (IsLoaded is false || Handler is null)
        {
            return;
        }

        switch (e.Action)
        {
            case NotifyCollectionChangedAction.Add when e.NewItems is not null:
                foreach (ToastItem toast in e.NewItems)
                {
                    AddToastView(toast, true);
                }
                break;

            case NotifyCollectionChangedAction.Remove when e.OldItems is not null:
                foreach (ToastItem toast in e.OldItems)
                {
                    if (toastViews.Remove(toast.Id, out var border))
                    {
                        _ = AnimateOutAndRemoveAsync(border);
                    }
                }
                break;

            default:
                RebuildToasts();
                break;
        }
    }

    private void RebuildToasts()
    {
        if (IsLoaded is false || Handler is null)
        {
            return;
        }

        toastViews.Clear();
        stack.Children.Clear();

        if (toastManager is null || palette is null || palette.AccentRamp is not { Length: >= 2 })
        {
            return;
        }

        foreach (var toast in toastManager.ActiveToasts)
        {
            AddToastView(toast, animate: false);
        }
    }

    private void AddToastView(ToastItem toast, bool animate)
    {
        if (palette is null || palette.AccentRamp is not { Length: >= 2 })
        {
            return;
        }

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

        grid.Add(new BoxView { Color = stripeColor, CornerRadius = new CornerRadius(10, 0, 10, 0) }, 0, 0);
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
            StrokeShape = new RoundRectangle {  CornerRadius = 10 },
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

        if (animate)
        {
            border.Opacity = 0;
            border.TranslationY = -16;
        }

        toastViews[toast.Id] = border;
        stack.Children.Add(border);

        if (animate)
        {
            Task.WhenAll(border.FadeToAsync(1, 200, Easing.CubicOut), border.TranslateToAsync(0, 0, 200, Easing.CubicOut));
        }
    }

    private async Task AnimateOutAndRemoveAsync(Border border)
    {
        await Task.WhenAll(border.FadeToAsync(0, 220, Easing.CubicIn), border.TranslateToAsync(0, 20, 220, Easing.CubicIn));

        if (IsLoaded && Handler is not null)
        {
            stack.Children.Remove(border);
        }
    }
}
