using System;
using System.Collections.Generic;
using System.Linq;
using System.Text;

namespace Melvor2MasterChest.Core;

public static class TextNormalizer
{
    private static readonly string[] BlockedTechnicalPrefixes =
    {
        "debug_", "test_", "dummy", "placeholder", "dev_", "internal_", "unused_"
    };

    private static readonly string[] BlockedExactIds =
    {
        "melvorbase:defaultweapon",
        "defaultweapon",
        "placeholder"
    };

    public static string FoldSearch(string? input)
    {
        if (string.IsNullOrWhiteSpace(input))
        {
            return string.Empty;
        }
        var sb = new StringBuilder(input.Length);
        foreach (char ch in input.Trim())
        {
            char lower = char.ToLowerInvariant(ch);
            sb.Append(lower == '\u0451' ? '\u0435' : lower);
        }
        return sb.ToString();
    }

    public static bool IsSanitizedSpawnableItem(string? id, string? displayName)
    {
        if (string.IsNullOrWhiteSpace(id) || string.IsNullOrWhiteSpace(displayName))
        {
            return false;
        }
        string cleanId = id.Trim().ToLowerInvariant();
        string cleanName = displayName.Trim().ToLowerInvariant();
        if (BlockedExactIds.Contains(cleanId) || BlockedExactIds.Contains(cleanName))
        {
            return false;
        }
        foreach (string prefix in BlockedTechnicalPrefixes)
        {
            if (cleanId.Contains(prefix, StringComparison.Ordinal)
                || cleanName.StartsWith(prefix, StringComparison.Ordinal))
            {
                return false;
            }
        }
        return true;
    }

    public static IReadOnlyList<CodexEntry> SanitizeAndDeduplicate(IEnumerable<CodexEntry> rawEntries)
    {
        var seen = new HashSet<string>(StringComparer.OrdinalIgnoreCase);
        var result = new List<CodexEntry>();
        foreach (CodexEntry entry in rawEntries)
        {
            string primaryName = string.IsNullOrWhiteSpace(entry.DisplayNameRu)
                ? entry.DisplayNameEn
                : entry.DisplayNameRu;
            if (!IsSanitizedSpawnableItem(entry.Id, primaryName))
            {
                continue;
            }
            if (!seen.Add(entry.Id))
            {
                continue;
            }
            result.Add(entry);
        }
        return result;
    }

    public static IReadOnlyList<CodexEntry> FilterCodex(
        IReadOnlyList<CodexEntry> entries,
        string? query,
        CodexCategory category,
        int maxResults = 60)
    {
        string needle = FoldSearch(query);
        int limit = Math.Max(1, maxResults);
        var matches = new List<CodexEntry>(Math.Min(limit, entries.Count));

        foreach (CodexEntry item in entries)
        {
            if (category != CodexCategory.All && item.Category != category)
            {
                continue;
            }
            if (needle.Length > 0 && !MatchesEntry(item, needle))
            {
                continue;
            }
            matches.Add(item);
            if (matches.Count >= limit)
            {
                break;
            }
        }
        return matches;
    }

    private static bool MatchesEntry(CodexEntry item, string foldedNeedle)
    {
        return FoldSearch(item.DisplayNameRu).Contains(foldedNeedle, StringComparison.Ordinal)
            || FoldSearch(item.DisplayNameEn).Contains(foldedNeedle, StringComparison.Ordinal)
            || FoldSearch(item.DropSummaryRu).Contains(foldedNeedle, StringComparison.Ordinal)
            || FoldSearch(item.DropSummaryEn).Contains(foldedNeedle, StringComparison.Ordinal)
            || FoldSearch(item.Id).Contains(foldedNeedle, StringComparison.Ordinal);
    }
}
