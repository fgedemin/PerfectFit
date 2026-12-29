using System.Windows.Input;
using PerfectFit.Client.Core.ViewModels;
using PerfectFit.Client.MAUI.Services;

namespace PerfectFit.Client.MAUI.Controls;

[ContentProperty(nameof(Body))]
public sealed class StateViewHost : ContentView
{
    public static readonly BindableProperty BodyProperty =
        BindableProperty.Create(nameof(Body), typeof(View), typeof(StateViewHost), null,
            propertyChanged: (b, _, newValue) => ((StateViewHost)b).bodyHost.Content = (View?)newValue);

    public static readonly BindableProperty StateProperty =
        BindableProperty.Create(nameof(State), typeof(ViewLoadState), typeof(StateViewHost), ViewLoadState.None,
            propertyChanged: (b, _, _) => ((StateViewHost)b).SyncState());

    public static readonly BindableProperty LoadingTextProperty =
        BindableProperty.Create(nameof(LoadingText), typeof(string), typeof(StateViewHost), OverlayLoadingService.DefaultMessage,
            propertyChanged: (b, _, newValue) => ((StateViewHost)b).loadingLabel.Text = (string?)newValue ?? OverlayLoadingService.DefaultMessage);

    public static readonly BindableProperty LoadingSubtitleProperty =
        BindableProperty.Create(nameof(LoadingSubtitle), typeof(string), typeof(StateViewHost), "Syncing with PerfectFit",
            propertyChanged: (b, _, newValue) => ((StateViewHost)b).loadingSubtitleLabel.Text = (string?)newValue ?? string.Empty);

    public static readonly BindableProperty EmptyTextProperty =
        BindableProperty.Create(nameof(EmptyText), typeof(string), typeof(StateViewHost), "No items available.",
            propertyChanged: (b, _, newValue) => ((StateViewHost)b).emptyLabel.Text = (string?)newValue ?? "No items available.");

    public static readonly BindableProperty ErrorMessageProperty =
        BindableProperty.Create(nameof(ErrorMessage), typeof(string), typeof(StateViewHost), string.Empty,
            propertyChanged: (b, _, _) => ((StateViewHost)b).SyncState());

    public static readonly BindableProperty RetryCommandProperty =
        BindableProperty.Create(nameof(RetryCommand), typeof(ICommand), typeof(StateViewHost), null,
            propertyChanged: (b, _, newValue) =>
            {
                var host = (StateViewHost)b;
                host.retryButton.Command = (ICommand?)newValue;
                host.retryButton.IsVisible = newValue is not null;
            });

    private readonly ContentView bodyHost;
    private readonly Grid loadingView;
    private readonly HalftoneDissolveAuraDrawable drawable = new() { ScrimColor = Colors.Transparent };
    private readonly GraphicsView graphicsView;
    private readonly Label loadingLabel;
    private readonly Label loadingSubtitleLabel;
    private readonly Border emptyView;
    private readonly Label emptyLabel;
    private readonly Border errorView;
    private readonly Label errorTitleLabel;
    private readonly Label errorLabel;
    private readonly Button retryButton;

    private IThemePaletteProvider? palette;
    private IDispatcherTimer? timer;

    public View? Body
    {
        get => (View?)GetValue(BodyProperty);
        set => SetValue(BodyProperty, value);
    }

    public ViewLoadState State
    {
        get => (ViewLoadState)GetValue(StateProperty);
        set => SetValue(StateProperty, value);
    }

    public string LoadingText
    {
        get => (string)GetValue(LoadingTextProperty);
        set => SetValue(LoadingTextProperty, value);
    }

    public string LoadingSubtitle
    {
        get => (string)GetValue(LoadingSubtitleProperty);
        set => SetValue(LoadingSubtitleProperty, value);
    }

    public string EmptyText
    {
        get => (string)GetValue(EmptyTextProperty);
        set => SetValue(EmptyTextProperty, value);
    }

    public string ErrorMessage
    {
        get => (string)GetValue(ErrorMessageProperty);
        set => SetValue(ErrorMessageProperty, value);
    }

    public ICommand? RetryCommand
    {
        get => (ICommand?)GetValue(RetryCommandProperty);
        set => SetValue(RetryCommandProperty, value);
    }

    public StateViewHost()
    {
        bodyHost = new ContentView();

        graphicsView = new GraphicsView
        {
            Drawable = drawable,
            HeightRequest = 180,
            HorizontalOptions = LayoutOptions.Fill,
            VerticalOptions = LayoutOptions.Center,
            InputTransparent = true
        };

        loadingLabel = new Label
        {
            Text = OverlayLoadingService.DefaultMessage,
            FontSize = 15,
            FontAttributes = FontAttributes.Bold,
            HorizontalTextAlignment = TextAlignment.Center,
            LineBreakMode = LineBreakMode.TailTruncation
        };

        loadingSubtitleLabel = new Label
        {
            Text = "Syncing with PerfectFit",
            FontSize = 12,
            HorizontalTextAlignment = TextAlignment.Center
        };

        var loadingTextStack = new VerticalStackLayout
        {
            Spacing = 2,
            HorizontalOptions = LayoutOptions.Center,
            VerticalOptions = LayoutOptions.Center,
            MaximumWidthRequest = 240,
            InputTransparent = true,
            Children = { loadingLabel, loadingSubtitleLabel }
        };

        loadingView = new Grid
        {
            VerticalOptions = LayoutOptions.Center,
            HorizontalOptions = LayoutOptions.Fill,
            Children = { graphicsView, loadingTextStack }
        };

        emptyLabel = new Label
        {
            Text = "No items available.",
            HorizontalTextAlignment = TextAlignment.Center
        };

        emptyView = new Border
        {
            VerticalOptions = LayoutOptions.Start,
            Content = emptyLabel
        };

        errorTitleLabel = new Label
        {
            Text = "Unable to Load",
            HorizontalTextAlignment = TextAlignment.Center
        };

        errorLabel = new Label
        {
            Text = "Something went wrong.",
            HorizontalTextAlignment = TextAlignment.Center
        };

        retryButton = new Button
        {
            Text = "Retry",
            HorizontalOptions = LayoutOptions.Center,
            IsVisible = false
        };

        errorView = new Border
        {
            VerticalOptions = LayoutOptions.Start,
            Content = new VerticalStackLayout
            {
                Spacing = 10,
                Children = { errorTitleLabel, errorLabel, retryButton }
            }
        };

        Content = new Grid
        {
            bodyHost,
            loadingView,
            emptyView,
            errorView
        };

        ApplyStyles();
        Loaded += OnLoaded;
        Unloaded += OnUnloaded;
        SyncState();
    }

    private void OnLoaded(object? sender, EventArgs e)
    {
        ApplyStyles();

        var services = Handler?.MauiContext?.Services;
        if (services is not null && palette is null)
        {
            palette = services.GetService<IThemePaletteProvider>();
            if (palette is not null)
            {
                palette.PaletteChanged += OnPaletteChanged;
                SyncPalette();
            }
        }

        SyncState();
    }

    private void OnUnloaded(object? sender, EventArgs e)
    {
        StopAnimation();

        palette?.PaletteChanged -= OnPaletteChanged;
        palette = null;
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

        drawable.ScrimColor = Colors.Transparent;
        drawable.CardColor = palette.LoadingCardBackground;
        drawable.Palette = palette.AccentRamp;
        loadingLabel.TextColor = palette.PrimaryText;
        loadingSubtitleLabel.TextColor = palette.MutedText;
        graphicsView.Invalidate();
    }

    private void ApplyStyles()
    {
        var cardStyle = TryGetStyle("CardBorderStyle");
        if (cardStyle is not null)
        {
            emptyView.Style = cardStyle;
            errorView.Style = cardStyle;
        }

        var sectionTitleStyle = TryGetStyle("SectionTitleStyle");
        if (sectionTitleStyle is not null)
        {
            errorTitleLabel.Style = sectionTitleStyle;
        }

        var mutedStyle = TryGetStyle("MutedLabelStyle");
        if (mutedStyle is not null)
        {
            emptyLabel.Style = mutedStyle;
            errorLabel.Style = mutedStyle;
        }
    }

    private void SyncState()
    {
        var isLoading = State == ViewLoadState.Loading;
        var isEmpty = State == ViewLoadState.Empty;
        var isError = State == ViewLoadState.Error;
        var showBody = State is ViewLoadState.None or ViewLoadState.Success;

        loadingView.IsVisible = isLoading;
        emptyView.IsVisible = isEmpty;
        errorView.IsVisible = isError;
        bodyHost.IsVisible = showBody;

        if (isError)
        {
            errorLabel.Text = string.IsNullOrWhiteSpace(ErrorMessage)
                ? "Something went wrong."
                : ErrorMessage;
            retryButton.IsVisible = RetryCommand is not null;
        }

        if (isLoading && IsLoaded)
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

    private static Style? TryGetStyle(string key)
    {
        if (Application.Current?.Resources is { } resources && resources.TryGetValue(key, out var value) && value is Style style)
        {
            return style;
        }

        return null;
    }
}