using PerfectFit.Client.MAUI.Services;

namespace PerfectFit.Client.MAUI.Controls;

public sealed class CelShadedCardAccentDrawable : IDrawable
{
    public bool IsDark { get; set; }
    public bool IsMuted { get; set; }
    public float CornerRadius { get; set; } = 12f;
    public Color CardColor { get; set; } = Colors.Transparent;
    public Color BorderColor { get; set; } = Colors.Transparent;
    public Color[] AccentRamp { get; set; } = [];
    public Color[] NeutralBands { get; set; } = [];

    public void Draw(ICanvas canvas, RectF dirtyRect)
    {
        if (dirtyRect.Width <= 2f || dirtyRect.Height <= 2f)
        {
            return;
        }

        canvas.SaveState();
        var clip = new PathF();
        clip.AppendRoundedRectangle(dirtyRect, CornerRadius);
        canvas.ClipPath(clip);

        canvas.FillColor = CardColor;
        canvas.FillRectangle(dirtyRect);

        var bands = BuildBands(CardColor);
        var w = dirtyRect.Width;
        var h = dirtyRect.Height;
        var skew = h * 0.90f;

        float[] startFracs = [0.585f, 0.607f, 0.645f, 0.710f];
        for (var i = 0; i < bands.Length; i++)
        {
            var bottomX = w * startFracs[i];
            var topX = bottomX + skew;
            var wedge = new PathF();
            wedge.MoveTo(bottomX, h);
            wedge.LineTo(topX, 0);
            wedge.LineTo(w + skew, 0);
            wedge.LineTo(w + skew, h);
            wedge.Close();
            canvas.FillColor = bands[i];
            canvas.FillPath(wedge);
        }

        canvas.RestoreState();

        canvas.StrokeColor = BorderColor;
        canvas.StrokeSize = 1f;
        canvas.DrawRoundedRectangle(0.5f, 0.5f, dirtyRect.Width - 1f, dirtyRect.Height - 1f, CornerRadius);
    }

    private Color[] BuildBands(Color cardBg)
    {
        if (IsMuted)
        {
            return NeutralBands is { Length: >= 4 } ? NeutralBands : [];
        }

        if (AccentRamp is not { Length: >= 4 })
        {
            return [];
        }

        var deep = AccentRamp[0];
        var primary = AccentRamp[1];
        var mid = AccentRamp[2];
        var light = AccentRamp[3];

        if (IsDark)
        {
            return
            [
                PlatformThemePaletteProvider.Blend(cardBg, deep, 0.25f),
                PlatformThemePaletteProvider.Blend(cardBg, deep, 0.52f),
                PlatformThemePaletteProvider.Blend(cardBg, primary, 0.72f),
                PlatformThemePaletteProvider.Blend(deep, primary, 0.65f)
            ];
        }

        var rightWedge = PlatformThemePaletteProvider.RelativeLuminance(primary) > 0.24 ? deep : primary;
        return
        [
            PlatformThemePaletteProvider.Blend(cardBg, light, 0.20f),
            PlatformThemePaletteProvider.Blend(cardBg, mid, 0.45f),
            PlatformThemePaletteProvider.Blend(cardBg, primary, 0.72f),
            rightWedge
        ];
    }
}
