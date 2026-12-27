using PerfectFit.Client.MAUI.Services;

namespace PerfectFit.Client.MAUI;

public partial class App : Application
{
    private readonly IServiceProvider serviceProvider;
    private readonly IThemePaletteProvider themePaletteProvider;

    public App(IServiceProvider serviceProvider, IThemePaletteProvider themePaletteProvider)
    {
        this.serviceProvider = serviceProvider;
        this.themePaletteProvider = themePaletteProvider;

        InitializeComponent();

        UserAppTheme = AppTheme.Unspecified;
        themePaletteProvider.ApplyCurrentPalette(this);
        RequestedThemeChanged += OnRequestedThemeChanged;
    }

    protected override Window CreateWindow(IActivationState? activationState)
    {
        var shell = serviceProvider.GetRequiredService<AppShell>();

        return new Window(shell)
        {
            Title = "PerfectFit"
        };
    }

    private void OnRequestedThemeChanged(object? sender, AppThemeChangedEventArgs e)
    {
        themePaletteProvider.ApplyCurrentPalette(this);
    }
}