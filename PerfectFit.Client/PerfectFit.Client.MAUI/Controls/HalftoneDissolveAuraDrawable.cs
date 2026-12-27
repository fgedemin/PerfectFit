namespace PerfectFit.Client.MAUI.Controls;

public sealed class HalftoneDissolveAuraDrawable : IDrawable
{
    public float Phase { get; set; } = 0.42f;
    public Color ScrimColor { get; set; } = Colors.Transparent;
    public Color CardColor { get; set; } = Colors.Transparent;
    public Color[] Palette { get; set; } = [];

    public void Draw(ICanvas canvas, RectF dirtyRect)
    {
        if (Palette is not { Length: > 0 })
        {
            return;
        }

        canvas.SaveState();

        canvas.FillColor = ScrimColor;
        canvas.FillRectangle(dirtyRect);

        var cardW = MathF.Min(MathF.Max(180f, dirtyRect.Width - 96f), 270f);
        const float cardH = 74f;
        var innerRect = new RectF((dirtyRect.Width - cardW) / 2f, (dirtyRect.Height - cardH) / 2f, cardW, cardH);
        const float innerR = 20f;

        const int ringCount = 4;
        const float ringStep = 8.0f;
        const float firstOffset = 5.5f;
        const float dotArcSpacing = 8.4f;

        var maxAuraExtent = firstOffset + (ringCount - 1) * ringStep + 4f;
        var auraBounds = new RectF(innerRect.Left - maxAuraExtent, innerRect.Top - maxAuraExtent, innerRect.Width + maxAuraExtent * 2f, innerRect.Height + maxAuraExtent * 2f);

        var dirX = MathF.Abs(MathF.Cos(-45f * MathF.PI / 180f));
        var dirY = MathF.Abs(MathF.Sin(-45f * MathF.PI / 180f));

        for (var ring = 0; ring < ringCount; ring++)
        {
            var offset = firstOffset + ring * ringStep;
            var ringRect = new RectF(innerRect.Left - offset, innerRect.Top - offset, innerRect.Width + offset * 2f, innerRect.Height + offset * 2f);
            var ringR = innerR + offset;

            var radialFalloff = 1f - ((float)ring / ringCount);
            var baseMaxR = 1.2f + radialFalloff * 2.2f;

            var pts = SampleRoundedRectPerimeter(ringRect, ringR, dotArcSpacing, staggerHalf: (ring % 2) == 1);

            foreach (var pt in pts)
            {
                var nx = (pt.X - auraBounds.Left) / auraBounds.Width;
                var ny = (pt.Y - auraBounds.Top) / auraBounds.Height;
                var proj = (nx * dirX) + (ny * dirY);
                var wDist = MathF.Abs(proj - Phase);
                var wave = MathF.Max(0f, 1f - wDist * 2.2f);
                wave = wave * wave * (3f - 2f * wave);

                var radius = baseMaxR * (0.62f + wave * 0.42f);
                var band = Math.Clamp((int)((0.20f + wave * 0.80f) * Palette.Length), 0, Palette.Length - 1);
                var alpha = (0.28f + wave * 0.72f) * (0.35f + radialFalloff * 0.65f);

                canvas.FillColor = Palette[band].WithAlpha(alpha);
                canvas.FillCircle(pt.X, pt.Y, radius);
            }
        }

        canvas.FillColor = CardColor;
        canvas.FillRoundedRectangle(innerRect, innerR);

        canvas.RestoreState();
    }

    private static List<PointF> SampleRoundedRectPerimeter(RectF rect, float radius, float targetSpacing, bool staggerHalf)
    {
        var r = MathF.Min(radius, MathF.Min(rect.Width / 2f, rect.Height / 2f));
        var straightW = MathF.Max(0f, rect.Width - 2f * r);
        var straightH = MathF.Max(0f, rect.Height - 2f * r);
        var arcLen = 0.5f * MathF.PI * r;
        var perimeter = 2f * straightW + 2f * straightH + 4f * arcLen;

        var count = Math.Max(12, (int)MathF.Round(perimeter / targetSpacing));
        var step = perimeter / count;
        var startShift = staggerHalf ? step * 0.5f : 0f;

        var pts = new List<PointF>(count);
        for (var i = 0; i < count; i++)
        {
            var d = (i * step + startShift) % perimeter;
            pts.Add(PointAlongRoundedRect(rect, r, straightW, straightH, arcLen, d));
        }

        return pts;
    }

    private static PointF PointAlongRoundedRect(RectF rect, float r, float sw, float sh, float arcLen, float d)
    {
        if (d < sw)
        {
            return new PointF(rect.Left + r + d, rect.Top);
        }

        d -= sw;

        if (d < arcLen)
        {
            var a = -MathF.PI / 2f + (d / r);
            return new PointF(rect.Right - r + MathF.Cos(a) * r, rect.Top + r + MathF.Sin(a) * r);
        }

        d -= arcLen;

        if (d < sh)
        {
            return new PointF(rect.Right, rect.Top + r + d);
        }

        d -= sh;

        if (d < arcLen)
        {
            var a = d / r;
            return new PointF(rect.Right - r + MathF.Cos(a) * r, rect.Bottom - r + MathF.Sin(a) * r);
        }

        d -= arcLen;

        if (d < sw)
        {
            return new PointF(rect.Right - r - d, rect.Bottom);
        }

        d -= sw;

        if (d < arcLen)
        {
            var a = MathF.PI / 2f + (d / r);
            return new PointF(rect.Left + r + MathF.Cos(a) * r, rect.Bottom - r + MathF.Sin(a) * r);
        }

        d -= arcLen;

        if (d < sh)
        {
            return new PointF(rect.Left, rect.Bottom - r - d);
        }

        d -= sh;

        var a4 = MathF.PI + (d / r);
        return new PointF(rect.Left + r + MathF.Cos(a4) * r, rect.Top + r + MathF.Sin(a4) * r);
    }
}
