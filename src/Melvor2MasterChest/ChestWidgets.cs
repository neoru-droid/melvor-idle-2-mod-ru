using System;
using Godot;

namespace Melvor2MasterChest;

/// <summary>
/// Vector physical-artifact widgets drawn natively via Godot 4 Control.Draw signals
/// (zero custom Godot C# scripts required -> zero ScriptManagerBridge risk).
/// </summary>
internal static class ChestWidgets
{
    public static Control CreateMelvorRibbon(
        Func<string> getText,
        Font font,
        int fontSize,
        Vector2 minSize,
        Texture2D? leadingIcon = null)
    {
        var ctrl = new Control
        {
            CustomMinimumSize = minSize,
            MouseFilter = Control.MouseFilterEnum.Ignore
        };
        ctrl.Draw += () =>
        {
            Vector2 sz = ctrl.Size;
            float w = sz.X;
            float h = sz.Y;
            if (w < 20f || h < 14f) return;

            Vector2[] pts =
            {
                new(4f, 0f),
                new(w - 4f, 0f),
                new(w, h * 0.25f),
                new(w - 5f, h * 0.52f),
                new(w, h * 0.80f),
                new(w - 4f, h),
                new(4f, h),
                new(0f, h * 0.78f),
                new(5f, h * 0.50f),
                new(0f, h * 0.22f)
            };

            var shadowPts = new Vector2[pts.Length];
            for (int i = 0; i < pts.Length; i++)
            {
                shadowPts[i] = new Vector2(pts[i].X, pts[i].Y + 3f);
            }
            ctrl.DrawColoredPolygon(shadowPts, new Color(0f, 0f, 0f, 0.42f));
            ctrl.DrawColoredPolygon(pts, ChestTheme.ParchmentFill);

            var outline = new Vector2[pts.Length + 1];
            Array.Copy(pts, outline, pts.Length);
            outline[pts.Length] = pts[0];
            ctrl.DrawPolyline(outline, ChestTheme.ParchmentBorder, 2f, true);

            string text = getText();
            Vector2 textSz = font.GetStringSize(text, HorizontalAlignment.Left, -1f, fontSize);
            float iconOffset = leadingIcon != null ? h * 0.82f : 0f;
            float totalW = textSz.X + iconOffset;
            float startX = (w - totalW) * 0.5f;

            if (leadingIcon != null)
            {
                float icSz = h * 0.72f;
                ctrl.DrawTextureRect(
                    leadingIcon,
                    new Rect2(startX, (h - icSz) * 0.5f, icSz, icSz),
                    false);
                startX += iconOffset;
            }

            float baselineY = (h + font.GetAscent(fontSize) - font.GetDescent(fontSize)) * 0.5f - 1f;
            ctrl.DrawString(
                font,
                new Vector2(startX, baselineY),
                text,
                HorizontalAlignment.Left,
                -1f,
                fontSize,
                ChestTheme.ParchmentInk);
        };
        return ctrl;
    }

    public static Control CreateChestCornerFrame()
    {
        var ctrl = new Control
        {
            MouseFilter = Control.MouseFilterEnum.Ignore
        };
        ctrl.SetAnchorsPreset(Control.LayoutPreset.FullRect);
        ctrl.Draw += () =>
        {
            Vector2 sz = ctrl.Size;
            float w = sz.X;
            float h = sz.Y;
            if (w < 60f || h < 60f) return;

            float m = 6f;
            float arm = 26f;
            Color gold = ChestTheme.BorderGold;
            Color rivetDark = new(0.20f, 0.14f, 0.06f, 1f);

            // 4 forged gold corner brackets
            ctrl.DrawLine(new Vector2(m, m + arm), new Vector2(m, m), gold, 4f, true);
            ctrl.DrawLine(new Vector2(m, m), new Vector2(m + arm, m), gold, 4f, true);

            ctrl.DrawLine(new Vector2(w - m - arm, m), new Vector2(w - m, m), gold, 4f, true);
            ctrl.DrawLine(new Vector2(w - m, m), new Vector2(w - m, m + arm), gold, 4f, true);

            ctrl.DrawLine(new Vector2(m, h - m - arm), new Vector2(m, h - m), gold, 4f, true);
            ctrl.DrawLine(new Vector2(m, h - m), new Vector2(m + arm, h - m), gold, 4f, true);

            ctrl.DrawLine(new Vector2(w - m - arm, h - m), new Vector2(w - m, h - m), gold, 4f, true);
            ctrl.DrawLine(new Vector2(w - m, h - m), new Vector2(w - m, h - m - arm), gold, 4f, true);

            // Corner rivets
            Vector2[] rivets =
            {
                new(m + 9f, m + 9f),
                new(w - m - 9f, m + 9f),
                new(m + 9f, h - m - 9f),
                new(w - m - 9f, h - m - 9f)
            };
            foreach (Vector2 r in rivets)
            {
                ctrl.DrawCircle(r, 4.5f, rivetDark);
                ctrl.DrawCircle(r, 3.2f, gold);
            }
        };
        return ctrl;
    }

    public static Control CreateAlchemicalFlask(
        Func<float> getFillRatio,
        Func<Color> getLiquidColor,
        Func<string> getValueText,
        Func<string> getLabelText,
        Func<double> getAnimTime,
        Font font,
        Action onClick)
    {
        var ctrl = new Control
        {
            CustomMinimumSize = new Vector2(118f, 162f),
            MouseDefaultCursorShape = Control.CursorShape.PointingHand
        };

        StyleBoxFlat glassBody = ChestTheme.MakeBox(
            new Color(0.063f, 0.086f, 0.102f, 0.94f),
            new Color(0.573f, 0.635f, 0.659f, 0.88f),
            20, 2, 0, 0);

        ctrl.Draw += () =>
        {
            Vector2 sz = ctrl.Size;
            float w = sz.X;
            float h = sz.Y;
            float fill = Math.Clamp(getFillRatio(), 0.08f, 0.96f);
            Color liq = getLiquidColor();
            double t = getAnimTime();

            // Flask neck & brass cork ring
            float nx1 = w * 0.34f;
            float nw = w * 0.32f;
            ctrl.DrawRect(new Rect2(nx1, 4f, nw, 16f), new Color(0.18f, 0.21f, 0.23f, 0.92f));
            ctrl.DrawRect(new Rect2(nx1 - 4f, 1f, nw + 8f, 6f), ChestTheme.BorderGold);

            // Glass body
            float by1 = 18f;
            float bh = h - 46f;
            var bodyRect = new Rect2(4f, by1, w - 8f, bh);
            ctrl.DrawStyleBox(glassBody, bodyRect);

            // Animated fluid fill
            float innerH = bh - 12f;
            float liqH = Math.Max(14f, innerH * fill);
            float ly1 = by1 + bh - 6f - liqH;
            StyleBoxFlat liqBox = ChestTheme.MakeBox(liq, liq.Lightened(0.18f), 14, 1, 0, 0);
            ctrl.DrawStyleBox(liqBox, new Rect2(9f, ly1, w - 18f, liqH));

            // Meniscus highlight
            ctrl.DrawLine(
                new Vector2(16f, ly1 + 2f),
                new Vector2(w - 16f, ly1 + 2f),
                liq.Lightened(0.35f),
                3f,
                true);

            // Subtle rising bubbles when active (fill > 0.2)
            if (fill > 0.20f)
            {
                for (int i = 0; i < 3; i++)
                {
                    float phase = (float)((t * (0.45 + i * 0.17) + i * 0.37) % 1.0);
                    float bx = 22f + (i * (w - 44f) * 0.45f) + MathF.Sin((float)t * 2f + i) * 3f;
                    float by = (by1 + bh - 12f) - phase * Math.Max(12f, liqH - 12f);
                    ctrl.DrawCircle(new Vector2(bx, by), 2.5f + (i % 2), new Color(1f, 1f, 1f, 0.45f));
                }
            }

            // Glass vertical specular highlight
            ctrl.DrawRect(new Rect2(13f, by1 + 10f, 5f, bh - 24f), new Color(1f, 1f, 1f, 0.20f));

            // Value text centered inside flask
            string val = getValueText();
            Vector2 vsz = font.GetStringSize(val, HorizontalAlignment.Left, -1f, 17);
            ctrl.DrawString(
                font,
                new Vector2((w - vsz.X) * 0.5f, by1 + bh * 0.55f),
                val,
                HorizontalAlignment.Left,
                -1f,
                17,
                new Color(1f, 0.99f, 0.96f, 1f));

            // Label below flask
            string lbl = getLabelText();
            Vector2 lsz = font.GetStringSize(lbl, HorizontalAlignment.Left, -1f, 13);
            ctrl.DrawString(
                font,
                new Vector2((w - lsz.X) * 0.5f, h - 7f),
                lbl,
                HorizontalAlignment.Left,
                -1f,
                13,
                ChestTheme.InkPrimary);
        };

        ctrl.GuiInput += (InputEvent ev) =>
        {
            if (ev is InputEventMouseButton mb && mb.Pressed && mb.ButtonIndex == MouseButton.Left)
            {
                onClick();
            }
        };
        return ctrl;
    }

    public static Control CreateBrassChronometer(
        Func<int> getTickSpeed,
        Font font,
        Action onClick)
    {
        var ctrl = new Control
        {
            CustomMinimumSize = new Vector2(196f, 196f),
            MouseDefaultCursorShape = Control.CursorShape.PointingHand
        };

        (string Label, float Deg)[] speedMarks =
        {
            ("1x", 145f), ("2x", 185f), ("3x", 220f),
            ("5x", 265f), ("10x", 320f), ("20x", 390f)
        };

        ctrl.Draw += () =>
        {
            Vector2 sz = ctrl.Size;
            float r = Math.Min(sz.X, sz.Y) * 0.44f;
            var center = new Vector2(sz.X * 0.5f, sz.Y * 0.5f);
            int speed = Math.Clamp(getTickSpeed(), 1, 20);

            // Outer drop shadow + brass rim + obsidian dial face
            ctrl.DrawCircle(center + new Vector2(0f, 4f), r + 8f, new Color(0f, 0f, 0f, 0.48f));
            ctrl.DrawCircle(center, r + 6f, new Color(0.635f, 0.494f, 0.227f, 1f));
            ctrl.DrawArc(center, r + 6f, 0f, Mathf.Tau, 48, new Color(0.894f, 0.769f, 0.463f, 1f), 2.5f, true);
            ctrl.DrawCircle(center, r, new Color(0.078f, 0.102f, 0.118f, 1f));

            // Speed progress arc
            float startRad = Mathf.DegToRad(140f);
            float endRad = Mathf.DegToRad(400f);
            ctrl.DrawArc(center, r - 12f, startRad, endRad, 36, new Color(0.25f, 0.32f, 0.31f, 0.65f), 7f, true);

            float needleDeg = speed switch
            {
                <= 1 => 145f,
                2 => 185f,
                3 => 220f,
                <= 5 => 265f,
                <= 10 => 320f,
                _ => 390f
            };
            ctrl.DrawArc(center, r - 12f, startRad, Mathf.DegToRad(needleDeg), 32, ChestTheme.EmeraldBtnHover, 7f, true);

            // Tick marks and labels
            foreach (var (lbl, deg) in speedMarks)
            {
                float rad = Mathf.DegToRad(deg);
                Vector2 dir = new(MathF.Cos(rad), MathF.Sin(rad));
                ctrl.DrawLine(center + dir * (r - 19f), center + dir * (r - 7f), ChestTheme.InkGold, 2f, true);
                Vector2 lPos = center + dir * (r - 32f);
                Vector2 lsz = font.GetStringSize(lbl, HorizontalAlignment.Left, -1f, 12);
                ctrl.DrawString(
                    font,
                    new Vector2(lPos.X - lsz.X * 0.5f, lPos.Y + 4f),
                    lbl,
                    HorizontalAlignment.Left,
                    -1f,
                    12,
                    ChestTheme.InkPrimary);
            }

            // Crimson brass needle
            float nRad = Mathf.DegToRad(needleDeg);
            Vector2 nTip = center + new Vector2(MathF.Cos(nRad), MathF.Sin(nRad)) * (r - 40f);
            ctrl.DrawLine(center, nTip, new Color(0.84f, 0.22f, 0.19f, 1f), 4f, true);
            ctrl.DrawCircle(center, 8f, ChestTheme.BorderGold);
            ctrl.DrawCircle(center, 3.5f, new Color(0.24f, 0.16f, 0.07f, 1f));

            // Center speed pill
            string pillTxt = $"{speed}x";
            StyleBoxFlat pill = ChestTheme.MakeBox(new Color(0.11f, 0.14f, 0.13f, 0.96f), ChestTheme.BorderGold, 7, 2, 0, 0);
            var pillRect = new Rect2(center.X - 34f, center.Y + r - 38f, 68f, 28f);
            ctrl.DrawStyleBox(pill, pillRect);
            Vector2 psz = font.GetStringSize(pillTxt, HorizontalAlignment.Left, -1f, 17);
            ctrl.DrawString(
                font,
                new Vector2(center.X - psz.X * 0.5f, pillRect.Position.Y + 20f),
                pillTxt,
                HorizontalAlignment.Left,
                -1f,
                17,
                ChestTheme.InkGold);
        };

        ctrl.GuiInput += (InputEvent ev) =>
        {
            if (ev is InputEventMouseButton mb && mb.Pressed && mb.ButtonIndex == MouseButton.Left)
            {
                onClick();
            }
        };
        return ctrl;
    }
}
