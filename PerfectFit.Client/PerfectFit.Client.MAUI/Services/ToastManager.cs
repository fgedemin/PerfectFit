using System.Collections.ObjectModel;
using PerfectFit.Client.Core.Abstractions;

namespace PerfectFit.Client.MAUI.Services;

public sealed record ToastItem(Guid Id, string Message, NotifierKind Kind);

public interface IToastManager
{
    ObservableCollection<ToastItem> ActiveToasts { get; }
    Task ShowAsync(string message, NotifierKind kind = NotifierKind.Info, int durationMs = 3500);
    void Dismiss(Guid id);
}

public sealed class ToastManager : IToastManager
{
    private const int MaxItems = 3;

    public ObservableCollection<ToastItem> ActiveToasts { get; } = [];

    public async Task ShowAsync(string message, NotifierKind kind = NotifierKind.Info, int durationMs = 3500)
    {
        if (string.IsNullOrWhiteSpace(message))
        {
            return;
        }

        var item = new ToastItem(Guid.NewGuid(), message.Trim(), kind);

        await MainThread.InvokeOnMainThreadAsync(() =>
        {
            while (ActiveToasts.Count >= MaxItems)
            {
                ActiveToasts.RemoveAt(0);
            }

            ActiveToasts.Add(item);
        });

        _ = AutoDismissAsync(item.Id, durationMs);
    }

    public void Dismiss(Guid id)
    {
        MainThread.BeginInvokeOnMainThread(() =>
        {
            for (var i = 0; i < ActiveToasts.Count; i++)
            {
                if (ActiveToasts[i].Id == id)
                {
                    ActiveToasts.RemoveAt(i);
                    break;
                }
            }
        });
    }

    private async Task AutoDismissAsync(Guid id, int durationMs)
    {
        await Task.Delay(durationMs);
        Dismiss(id);
    }
}
