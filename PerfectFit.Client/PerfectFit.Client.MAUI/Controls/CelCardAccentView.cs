using PerfectFit.Client.MAUI.Services;

namespace PerfectFit.Client.MAUI.Controls;

public sealed class CelCardAccentView : GraphicsView
{
    public static readonly BindableProperty IsMutedProperty =
        BindableProperty.Create(nameof(IsMuted), typeof(bool), typeof(CelCardAccentView), false, propertyChanged: (b, _, _) => ((CelCardAccentView)b).SyncTheme());

    private readonly CelShadedCardAccentDrawable drawable = new();
    private IThemePaletteProvider? palette;

    public bool IsMuted
    {
        get => (bool)GetValue(IsMutedProperty);
        set => SetValue(IsMutedProperty, value);
    }

    public CelCardAccentView()
    {
        Drawable = drawable;
        InputTransparent = true;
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
                    SyncTheme();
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
        SyncTheme();
    }

    private void SyncTheme()
    {
        drawable.IsMuted = IsMuted;

        if (palette is not null)
        {
            drawable.IsDark = palette.IsDark;
            drawable.CardColor = palette.CelCardBackground;
            drawable.BorderColor = palette.CardBorder;
            drawable.AccentRamp = palette.AccentRamp;
            drawable.NeutralBands = palette.NeutralBands;
        }

        Invalidate();
    }
}
