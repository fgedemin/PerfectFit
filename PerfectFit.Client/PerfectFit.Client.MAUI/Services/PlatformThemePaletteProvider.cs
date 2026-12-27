namespace PerfectFit.Client.MAUI.Services;

internal static class ThemeColorKeys
{
    public const string DarkSuffix = "Dark";
    public const string LightSuffix = "Light";

    public const string DefaultAccentDeep = "DefaultAccentDeep";
    public const string DefaultAccentPrimary = "DefaultAccentPrimary";
    public const string DefaultAccentMid = "DefaultAccentMid";
    public const string DefaultAccentLight = "DefaultAccentLight";

    public const string NeutralBand0 = "NeutralBand0";
    public const string NeutralBand1 = "NeutralBand1";
    public const string NeutralBand2 = "NeutralBand2";
    public const string NeutralBand3 = "NeutralBand3";

    public const string AccentDeep = "AccentDeep";
    public const string AccentPrimary = "AccentPrimary";
    public const string AccentMid = "AccentMid";
    public const string AccentLight = "AccentLight";
    public const string CelWedgeSolid = "CelWedgeSolid";
    public const string CelWedgeText = "CelWedgeText";
    public const string PillBackground = "PillBackground";
    public const string PillText = "PillText";
    public const string OnAccentText = "OnAccentText";
}

public interface IThemePaletteProvider
{
    bool IsDark { get; }
    Color[] AccentRamp { get; }
    Color[] NeutralBands { get; }
    Color CelWedgeTextColor { get; }
    Color CelCardBackground { get; }
    Color LoadingCardBackground { get; }
    Color CardBorder { get; }
    Color PrimaryText { get; }
    Color MutedText { get; }
    Color DangerColor { get; }
    Color InactiveStarColor { get; }
    Color ToastCardBackground { get; }
    Color ToastCardBorder { get; }
    Color ToastInfoColor { get; }
    Color OverlayScrim { get; }
    event EventHandler? PaletteChanged;
    void ApplyCurrentPalette(Application app);
}

public sealed class PlatformThemePaletteProvider : IThemePaletteProvider
{
    public bool IsDark { get; private set; }
    public Color[] AccentRamp { get; private set; } = [];
    public Color[] NeutralBands { get; private set; } = [];
    public Color CelWedgeTextColor { get; private set; } = Colors.Transparent;
    public Color CelCardBackground { get; private set; } = Colors.Transparent;
    public Color LoadingCardBackground { get; private set; } = Colors.Transparent;
    public Color CardBorder { get; private set; } = Colors.Transparent;
    public Color PrimaryText { get; private set; } = Colors.Transparent;
    public Color MutedText { get; private set; } = Colors.Transparent;
    public Color DangerColor { get; private set; } = Colors.Transparent;
    public Color InactiveStarColor { get; private set; } = Colors.Transparent;
    public Color ToastCardBackground { get; private set; } = Colors.Transparent;
    public Color ToastCardBorder { get; private set; } = Colors.Transparent;
    public Color ToastInfoColor { get; private set; } = Colors.Transparent;
    public Color OverlayScrim { get; private set; } = Colors.Transparent;

    public event EventHandler? PaletteChanged;

    public void ApplyCurrentPalette(Application app)
    {
        ArgumentNullException.ThrowIfNull(app);

        var res = app.Resources;
        IsDark = app.RequestedTheme == AppTheme.Dark;
        var suffix = IsDark ? ThemeColorKeys.DarkSuffix : ThemeColorKeys.LightSuffix;

        Color Read(string key)
        {
            if (res.TryGetValue(key, out var val) && val is Color color)
            {
                return color;
            }

            throw new KeyNotFoundException($"Theme color resource '{key}' was not found in Colors.xaml.");
        }

        Color ReadThemed(string baseKey)
        {
            return Read($"{baseKey}{suffix}");
        }

        Color[] fallbackRamp =
        [
            Read(ThemeColorKeys.DefaultAccentDeep),
            Read(ThemeColorKeys.DefaultAccentPrimary),
            Read(ThemeColorKeys.DefaultAccentMid),
            Read(ThemeColorKeys.DefaultAccentLight)
        ];

        AccentRamp = ResolveOsAccentRamp(fallbackRamp);
        NeutralBands =
        [
            ReadThemed(ThemeColorKeys.NeutralBand0),
            ReadThemed(ThemeColorKeys.NeutralBand1),
            ReadThemed(ThemeColorKeys.NeutralBand2),
            ReadThemed(ThemeColorKeys.NeutralBand3)
        ];

        CelCardBackground = ReadThemed(nameof(CelCardBackground));
        LoadingCardBackground = ReadThemed(nameof(LoadingCardBackground));
        CardBorder = ReadThemed(nameof(CardBorder));
        PrimaryText = ReadThemed(nameof(PrimaryText));
        MutedText = ReadThemed(nameof(MutedText));
        DangerColor = ReadThemed(nameof(DangerColor));
        InactiveStarColor = ReadThemed(nameof(InactiveStarColor));
        ToastCardBackground = ReadThemed(nameof(ToastCardBackground));
        ToastCardBorder = ReadThemed(nameof(ToastCardBorder));
        ToastInfoColor = Read(nameof(ToastInfoColor));
        OverlayScrim = Read(nameof(OverlayScrim));

        var onAccentText = Read(ThemeColorKeys.OnAccentText);
        var deep = AccentRamp[0];
        var primary = AccentRamp[1];
        var mid = AccentRamp[2];
        var light = AccentRamp[3];

        var lightModeWedge = RelativeLuminance(primary) > 0.24 ? deep : primary;
        CelWedgeTextColor = IsDark
            ? (RelativeLuminance(light) >= 0.35 ? light : onAccentText)
            : onAccentText;

        res[ThemeColorKeys.AccentDeep] = deep;
        res[ThemeColorKeys.AccentPrimary] = primary;
        res[ThemeColorKeys.AccentMid] = mid;
        res[ThemeColorKeys.AccentLight] = light;
        res[ThemeColorKeys.CelWedgeSolid] = IsDark ? Blend(deep, Colors.Black, 0.12f) : lightModeWedge;
        res[ThemeColorKeys.CelWedgeText] = CelWedgeTextColor;
        res[ThemeColorKeys.PillBackground] = primary;
        res[ThemeColorKeys.PillText] = onAccentText;

        PaletteChanged?.Invoke(this, EventArgs.Empty);
    }

    private static Color[] ResolveOsAccentRamp(Color[] fallbackRamp)
    {
#if WINDOWS
        try
        {
            var ui = new Windows.UI.ViewManagement.UISettings();
            var accent = ToMauiColor(ui.GetColorValue(Windows.UI.ViewManagement.UIColorType.Accent));
            var dark2 = ToMauiColor(ui.GetColorValue(Windows.UI.ViewManagement.UIColorType.AccentDark2));
            var light1 = ToMauiColor(ui.GetColorValue(Windows.UI.ViewManagement.UIColorType.AccentLight1));
            var light2 = ToMauiColor(ui.GetColorValue(Windows.UI.ViewManagement.UIColorType.AccentLight2));

            if (accent.Alpha > 0.5f && Saturation(accent) > 0.12f)
            {
                var deep = RelativeLuminance(dark2) < 0.18 ? dark2 : Blend(accent, Colors.Black, 0.45f);
                var primary = RelativeLuminance(accent) < 0.28 ? accent : Blend(accent, Colors.Black, 0.25f);
                var light = RelativeLuminance(light2) > 0.35 ? light2 : Blend(accent, Colors.White, 0.45f);
                return [deep, primary, light1, light];
            }
        }
        catch
        {
            // Fall back to Colors.xaml default accent ramp
        }
#elif ANDROID
        try
        {
            if (OperatingSystem.IsAndroidVersionAtLeast(31))
            {
                var ctx = Android.App.Application.Context;
                var a1Dark = ToAndroidColor(ctx, Android.Resource.Color.SystemAccent1700);
                var a1Primary = ToAndroidColor(ctx, Android.Resource.Color.SystemAccent1600);
                var a1Mid = ToAndroidColor(ctx, Android.Resource.Color.SystemAccent1400);
                var a2Light = ToAndroidColor(ctx, Android.Resource.Color.SystemAccent2200);
                var a1Light = ToAndroidColor(ctx, Android.Resource.Color.SystemAccent1200);

                var light = ColorDistance(a1Light, a2Light) > 0.08f ? a2Light : a1Light;
                return [a1Dark, a1Primary, a1Mid, light];
            }
        }
        catch
        {
            // Fall back to Colors.xaml default accent ramp
        }
#endif
        return fallbackRamp;
    }

#if WINDOWS
    private static Color ToMauiColor(Windows.UI.Color c)
    {
        return Color.FromRgba(c.R, c.G, c.B, c.A);
    }
#endif

#if ANDROID
    private static Color ToAndroidColor(Android.Content.Context ctx, int resId)
    {
        return Color.FromUint((uint)ctx.GetColor(resId));
    }

    private static float ColorDistance(Color a, Color b)
    {
        var dr = a.Red - b.Red;
        var dg = a.Green - b.Green;
        var db = a.Blue - b.Blue;
        return MathF.Sqrt(dr * dr + dg * dg + db * db);
    }
#endif

    public static double RelativeLuminance(Color c)
    {
        static double Linear(float channel)
        {
            return channel <= 0.03928f ? channel / 12.92 : Math.Pow((channel + 0.055) / 1.055, 2.4);
        }

        return 0.2126 * Linear(c.Red) + 0.7152 * Linear(c.Green) + 0.0722 * Linear(c.Blue);
    }

    private static float Saturation(Color c)
    {
        var max = MathF.Max(c.Red, MathF.Max(c.Green, c.Blue));
        var min = MathF.Min(c.Red, MathF.Min(c.Green, c.Blue));
        return max <= 0.001f ? 0f : (max - min) / max;
    }

    public static Color Blend(Color from, Color to, float t)
    {
        t = Math.Clamp(t, 0f, 1f);
        return new Color(
            from.Red + (to.Red - from.Red) * t,
            from.Green + (to.Green - from.Green) * t,
            from.Blue + (to.Blue - from.Blue) * t,
            from.Alpha + (to.Alpha - from.Alpha) * t);
    }
}
