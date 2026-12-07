using System;
using System.Collections.Generic;

namespace Melvor2MasterChest.Core;

public sealed class TrainerSafeGuard
{
    private readonly Dictionary<string, string> _disabledFeatures = new(StringComparer.OrdinalIgnoreCase);

    public IReadOnlyDictionary<string, string> DisabledFeatures => _disabledFeatures;

    public bool IsDisabled(string featureId) => _disabledFeatures.ContainsKey(featureId);

    public bool TryRun(string featureId, Action action, out string? errorMessage)
    {
        if (_disabledFeatures.ContainsKey(featureId))
        {
            errorMessage = _disabledFeatures[featureId];
            return false;
        }
        try
        {
            action();
            errorMessage = null;
            return true;
        }
        catch (Exception ex)
        {
            errorMessage = $"{ex.GetType().Name}: {ex.Message}";
            _disabledFeatures[featureId] = errorMessage;
            return false;
        }
    }

    public T? TryRun<T>(string featureId, Func<T> func, T? fallback = default)
    {
        if (_disabledFeatures.ContainsKey(featureId))
        {
            return fallback;
        }
        try
        {
            return func();
        }
        catch (Exception ex)
        {
            _disabledFeatures[featureId] = $"{ex.GetType().Name}: {ex.Message}";
            return fallback;
        }
    }

    public void ResetFeature(string featureId) => _disabledFeatures.Remove(featureId);
}
