using PerfectFit.Client.Core.Abstractions;

namespace PerfectFit.Client.MAUI.Services;

public sealed class MauiNotifier(IToastManager toastManager) : INotifier
{
    public Task ShowAsync(string message, NotifierKind kind = NotifierKind.Info)
    {
        var durationMs = kind switch
        {
            NotifierKind.Success => 3200,
            NotifierKind.Error => 5000,
            _ => 3500
        };

        return toastManager.ShowAsync(message, kind, durationMs);
    }
}
