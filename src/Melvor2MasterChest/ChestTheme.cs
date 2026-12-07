using System.Collections.Generic;
using Godot;

namespace Melvor2MasterChest;

/// <summary>
/// Native Melvor Idle 2 palette & StyleBox helpers matching approved Gate 1 Option B
/// ("Runic Master's Chest", WCAG contrast >= 4.5:1 across all surfaces).
/// </summary>
internal static class ChestTheme
{
    public static readonly Color BackdropDim = new(0.031f, 0.039f, 0.047f, 0.62f);
    public static readonly Color ChestOuter = new(0.094f, 0.114f, 0.129f, 0.98f);
    public static readonly Color ChestChamber = new(0.071f, 0.086f, 0.098f, 0.96f);
    public static readonly Color CardBg = new(0.110f, 0.133f, 0.149f, 0.98f);
    public static readonly Color CardActiveBg = new(0.125f, 0.259f, 0.188f, 0.98f);
    public static readonly Color InputBg = new(0.047f, 0.063f, 0.071f, 0.98f);

    public static readonly Color BorderIron = new(0.32f, 0.37f, 0.41f, 0.95f);
    public static readonly Color BorderGold = new(0.769f, 0.635f, 0.306f, 1.0f);
    public static readonly Color BorderEmerald = new(0.369f, 0.808f, 0.573f, 1.0f);

    public static readonly Color InkPrimary = new(0.933f, 0.949f, 0.933f, 1.0f);
    public static readonly Color InkMuted = new(0.655f, 0.722f, 0.702f, 1.0f);
    public static readonly Color InkGold = new(0.949f, 0.878f, 0.620f, 1.0f);

    public static readonly Color ParchmentFill = new(0.910f, 0.875f, 0.776f, 1.0f);
    public static readonly Color ParchmentInk = new(0.133f, 0.094f, 0.063f, 1.0f);
    public static readonly Color ParchmentBorder = new(0.569f, 0.463f, 0.282f, 1.0f);

    public static readonly Color EmeraldBtn = new(0.165f, 0.494f, 0.337f, 1.0f);
    public static readonly Color EmeraldBtnHover = new(0.208f, 0.588f, 0.408f, 1.0f);
    public static readonly Color CrimsonBtn = new(0.643f, 0.180f, 0.204f, 1.0f);
    public static readonly Color CrimsonBtnHover = new(0.745f, 0.220f, 0.247f, 1.0f);
    public static readonly Color SlateBtn = new(0.157f, 0.188f, 0.212f, 1.0f);
    public static readonly Color SlateBtnHover = new(0.220f, 0.259f, 0.290f, 1.0f);
    public static readonly Color BrassIngot = new(0.180f, 0.212f, 0.188f, 1.0f);

    public static readonly Color FlaskRuby = new(0.729f, 0.165f, 0.204f, 0.92f);
    public static readonly Color FlaskAmber = new(0.808f, 0.604f, 0.149f, 0.92f);
    public static readonly Color FlaskTeal = new(0.173f, 0.596f, 0.455f, 0.92f);
    public static readonly Color FlaskEmpty = new(0.19f, 0.23f, 0.25f, 0.85f);

    private static readonly Dictionary<string, Texture2D?> IconCache = new();
    private static Font? _cachedFont;

    public static Font GetGameFont(Node? root)
    {
        if (_cachedFont != null) return _cachedFont;
        string[] candidates =
        {
            "res://Assets/Fonts/DefaultVariableFont.ttf",
            "res://Assets/Fonts/Default_Regular.ttf",
            "res://Theme/DefaultVariableFont.ttf"
        };
        foreach (string path in candidates)
        {
            if (ResourceLoader.Exists(path))
            {
                Font? f = ResourceLoader.Load<Font>(path);
                if (f != null)
                {
                    _cachedFont = f;
                    return f;
                }
            }
        }
        if (root is Control c)
        {
            Font? themeFont = c.GetThemeDefaultFont();
            if (themeFont != null)
            {
                _cachedFont = themeFont;
                return themeFont;
            }
        }
        _cachedFont = ThemeDB.FallbackFont;
        return _cachedFont;
    }

    public static Texture2D? LoadResTexture(string resPath)
    {
        if (IconCache.TryGetValue(resPath, out Texture2D? cached))
        {
            return cached;
        }
        Texture2D? loaded = ResourceLoader.Exists(resPath)
            ? ResourceLoader.Load<Texture2D>(resPath)
            : null;
        IconCache[resPath] = loaded;
        return loaded;
    }

    public static StyleBoxFlat MakeBox(
        Color bg,
        Color border,
        int radius = 10,
        int borderWidth = 2,
        int padH = 10,
        int padV = 6)
    {
        var sb = new StyleBoxFlat
        {
            BgColor = bg,
            BorderColor = border,
            BorderWidthLeft = borderWidth,
            BorderWidthTop = borderWidth,
            BorderWidthRight = borderWidth,
            BorderWidthBottom = borderWidth,
            CornerRadiusTopLeft = radius,
            CornerRadiusTopRight = radius,
            CornerRadiusBottomRight = radius,
            CornerRadiusBottomLeft = radius,
            ContentMarginLeft = padH,
            ContentMarginRight = padH,
            ContentMarginTop = padV,
            ContentMarginBottom = padV
        };
        return sb;
    }

    public static void StyleButton(
        Button btn,
        Color bg,
        Color hover,
        Color border,
        Color ink,
        int fontSize = 14,
        int radius = 8,
        int padH = 10,
        int padV = 6)
    {
        btn.AddThemeStyleboxOverride("normal", MakeBox(bg, border, radius, 2, padH, padV));
        btn.AddThemeStyleboxOverride("hover", MakeBox(hover, BorderGold, radius, 2, padH, padV));
        btn.AddThemeStyleboxOverride("pressed", MakeBox(bg.Darkened(0.15f), BorderEmerald, radius, 2, padH, padV));
        btn.AddThemeStyleboxOverride("focus", MakeBox(hover, BorderGold, radius, 2, padH, padV));
        btn.AddThemeColorOverride("font_color", ink);
        btn.AddThemeColorOverride("font_hover_color", ink);
        btn.AddThemeColorOverride("font_pressed_color", ink);
        btn.AddThemeFontSizeOverride("font_size", fontSize);
        btn.MouseDefaultCursorShape = Control.CursorShape.PointingHand;
    }
}
