using System;

namespace Melvor2MasterChest.Core;

public readonly record struct ChestRect(float X, float Y, float Width, float Height, float Scale);

public static class ScaleLayout
{
    public const float BaseChestWidth = 1240f;
    public const float BaseChestHeight = 760f;
    public const float MaxCenteredFootprintPct = 75.0f;

    public static int ComputeRecommendedScale(int viewportWidth, int viewportHeight)
    {
        if (viewportWidth <= 0 || viewportHeight <= 0)
        {
            return 100;
        }
        if (viewportWidth <= 1366 || viewportHeight <= 820)
        {
            return 80;
        }
        if (viewportWidth >= 2500 && viewportHeight >= 1400)
        {
            return 125;
        }
        return 100;
    }

    public static int NormalizeScale(int scalePercent)
    {
        return scalePercent switch
        {
            <= 85 => 80,
            >= 115 => 125,
            _ => 100
        };
    }

    public static ChestRect ComputeChestRect(int viewportWidth, int viewportHeight, int requestedScalePct)
    {
        float vw = Math.Max(640f, viewportWidth);
        float vh = Math.Max(480f, viewportHeight);
        float desiredScale = NormalizeScale(requestedScalePct) / 100f;

        float maxScaleX = (vw - 36f) / BaseChestWidth;
        float maxScaleY = (vh - 52f) / BaseChestHeight;
        float clampedScale = Math.Clamp(Math.Min(desiredScale, Math.Min(maxScaleX, maxScaleY)), 0.55f, 1.35f);

        float w = BaseChestWidth * clampedScale;
        float h = BaseChestHeight * clampedScale;
        float x = (vw - w) * 0.5f;
        float y = (vh - h) * 0.5f + 8f;
        return new ChestRect(x, y, w, h, clampedScale);
    }

    public static double ComputeFootprintPercent(int viewportWidth, int viewportHeight, ChestRect rect)
    {
        double area = Math.Max(1.0, (double)viewportWidth * viewportHeight);
        double chestArea = (double)rect.Width * rect.Height;
        return Math.Round((chestArea / area) * 100.0, 2);
    }
}
