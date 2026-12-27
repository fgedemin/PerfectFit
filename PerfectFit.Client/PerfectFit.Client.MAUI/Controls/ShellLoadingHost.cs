using System.ComponentModel;
using PerfectFit.Client.MAUI.Services;

namespace PerfectFit.Client.MAUI.Controls;

public sealed class ShellLoadingHost : ContentView
{
    private const string DefaultSubtitle = "Syncing with PerfectFit";

    private readonly HalftoneDissolveAuraDrawable drawable = new();
    private readonly GraphicsView graphicsView;
    private readonly Label titleLabel;
    private readonly Label subtitleLabel;

    private OverlayLoadingService? loadingService;
    private IThemePaletteProvider? palette;
    private IDispatcherTimer? timer;

    public ShellLoadingHost()
    {
        IsVisible = false;
        InputTransparent = false;

        graphicsView = new GraphicsView
        {
            Drawable = drawable,
            HorizontalOptions = LayoutOptions.Fill,
            VerticalOptions = LayoutOptions.Fill
        };

        titleLabel = new Label
        {
            Text = OverlayLoadingService.DefaultMessage,
            FontSize = 15,
            FontAttributes = FontAttributes.Bold,
            HorizontalTextAlignment = TextAlignment.Center,
            LineBreakMode = LineBreakMode.TailTruncation
        };

        subtitleLabel = new Label
        {
            Text = DefaultSubtitle,
            FontSize = 12,
            HorizontalTextAlignment = TextAlignment.Center
        };

        var textStack = new VerticalStackLayout
        {
            Spacing = 2,
            HorizontalOptions = LayoutOptions.Center,
            VerticalOptions = LayoutOptions.Center,
            MaximumWidthRequest = 240,
            InputTransparent = true
        };

        textStack.Add(titleLabel);
        textStack.Add(subtitleLabel);

        var root = new Grid
        {
            graphicsView,
            textStack
        };

        Content = root;

        HandlerChanged += OnHandlerChanged;
    }

    private void OnHandlerChanged(object? sender, EventArgs e)
    {
        if (Handler is not null)
        {
            var services = Handler.MauiContext?.Services;
            if (services is not null && loadingService is null)
            {
                loadingService = services.GetService<OverlayLoadingService>();
                palette = services.GetService<IThemePaletteProvider>();

                if (palette is not null)
                {
                    palette.PaletteChanged += OnPaletteChanged;
                    SyncPalette();
                }

                if (loadingService is not null)
                {
                    loadingService.PropertyChanged += OnLoadingPropertyChanged;
                    SyncLoadingState();
                }
            }
        }
        else
        {
            StopAnimation();

            loadingService?.PropertyChanged -= OnLoadingPropertyChanged;
            loadingService = null;

            palette?.PaletteChanged -= OnPaletteChanged;
            palette = null;
        }
    }

    private void OnPaletteChanged(object? sender, EventArgs e)
    {
        SyncPalette();
    }

    private void SyncPalette()
    {
        if (palette is null)
        {
            return;
        }

        drawable.ScrimColor = palette.OverlayScrim;
        drawable.CardColor = palette.LoadingCardBackground;
        drawable.Palette = palette.AccentRamp;
        titleLabel.TextColor = palette.PrimaryText;
        subtitleLabel.TextColor = palette.MutedText;
        graphicsView.Invalidate();
    }

    private void OnLoadingPropertyChanged(object? sender, PropertyChangedEventArgs e)
    {
        SyncLoadingState();
    }

    private void SyncLoadingState()
    {
        if (loadingService is null)
        {
            return;
        }

        titleLabel.Text = loadingService.Message;
        IsVisible = loadingService.IsBusy;

        if (IsVisible)
        {
            StartAnimation();
        }
        else
        {
            StopAnimation();
        }
    }

    private void StartAnimation()
    {
        if (timer is not null || Dispatcher is null)
        {
            return;
        }

        timer = Dispatcher.CreateTimer();
        timer.Interval = TimeSpan.FromMilliseconds(33);
        timer.Tick += (_, _) =>
        {
            const float phaseStart = -0.50f;
            const float phaseEnd = 1.92f;

            drawable.Phase += 0.022f;

            if (drawable.Phase > phaseEnd)
            {
                drawable.Phase = phaseStart;
            }

            graphicsView.Invalidate();
        };

        timer.Start();
    }

    private void StopAnimation()
    {
        timer?.Stop();
        timer = null;
    }
}
