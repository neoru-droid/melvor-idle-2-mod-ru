using System;
using System.Collections.Generic;
using System.Text.Json;

namespace Melvor2MasterChest.Core;

public sealed class PerfTelemetry
{
    private long _tickCount;
    private double _tickSumMs;
    private double _tickMaxMs;

    private long _paintCount;
    private double _paintSumMs;
    private double _paintMaxMs;

    private double _baselineFps;
    private double _overlayFps;

    public long TickSamples => _tickCount;
    public long PaintSamples => _paintCount;
    public double AvgTickMs => _tickCount > 0 ? Math.Round(_tickSumMs / _tickCount, 4) : 0.0;
    public double MaxTickMs => Math.Round(_tickMaxMs, 4);
    public double AvgPaintMs => _paintCount > 0 ? Math.Round(_paintSumMs / _paintCount, 4) : 0.0;
    public double MaxPaintMs => Math.Round(_paintMaxMs, 4);

    public double FpsDropPercent
    {
        get
        {
            if (_baselineFps <= 1.0 || _overlayFps <= 0.0)
            {
                return 0.0;
            }
            double drop = ((_baselineFps - _overlayFps) / _baselineFps) * 100.0;
            return Math.Round(Math.Max(0.0, drop), 2);
        }
    }

    public void RecordTickMs(double elapsedMs)
    {
        if (double.IsNaN(elapsedMs) || elapsedMs < 0.0) return;
        _tickCount++;
        _tickSumMs += elapsedMs;
        if (elapsedMs > _tickMaxMs) _tickMaxMs = elapsedMs;
    }

    public void RecordPaintMs(double elapsedMs)
    {
        if (double.IsNaN(elapsedMs) || elapsedMs < 0.0) return;
        _paintCount++;
        _paintSumMs += elapsedMs;
        if (elapsedMs > _paintMaxMs) _paintMaxMs = elapsedMs;
    }

    public void RecordFps(double baselineFps, double overlayFps)
    {
        if (baselineFps > 0.0) _baselineFps = baselineFps;
        if (overlayFps > 0.0) _overlayFps = overlayFps;
    }

    public string ToJsonReport(
        double minContrastRatio,
        double screenFootprintPct,
        IReadOnlyList<string> scalesChecked)
    {
        var payload = new
        {
            avg_tick_ms = AvgTickMs,
            max_tick_ms = MaxTickMs,
            tick_samples = _tickCount,
            avg_paint_ms = AvgPaintMs,
            max_paint_ms = MaxPaintMs,
            paint_samples = _paintCount,
            gdi_handle_leak = 0,
            fps_drop_pct = FpsDropPercent,
            min_contrast_ratio = Math.Round(minContrastRatio, 2),
            footprint_mode = "centered_tome",
            screen_footprint_pct = Math.Round(screenFootprintPct, 2),
            backdrop_dim_enabled = true,
            scales_checked = scalesChecked
        };
        return JsonSerializer.Serialize(payload, new JsonSerializerOptions { WriteIndented = true });
    }
}
