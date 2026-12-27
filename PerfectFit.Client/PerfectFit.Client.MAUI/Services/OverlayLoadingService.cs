using CommunityToolkit.Mvvm.ComponentModel;
using PerfectFit.Client.Core.Abstractions;

namespace PerfectFit.Client.MAUI.Services;

public sealed partial class OverlayLoadingService : ObservableObject, ILoadingService
{
    internal const string DefaultMessage = "Loading...";

    private readonly Lock gate = new();
    private readonly Stack<string> messages = new();
    private int activeCount;

    [ObservableProperty]
    public partial bool IsBusy { get; set; }

    [ObservableProperty]
    public partial string Message { get; set; } = DefaultMessage;

    public Task<IAsyncDisposable> BeginScopeAsync(string? message = null)
    {
        var displayMessage = string.IsNullOrWhiteSpace(message) ? DefaultMessage : message.Trim();

        lock (gate)
        {
            activeCount++;
            messages.Push(displayMessage);
        }

        MainThread.BeginInvokeOnMainThread(() =>
        {
            Message = displayMessage;
            IsBusy = true;
        });

        IAsyncDisposable scope = new LoadingScope(this);
        return Task.FromResult(scope);
    }

    private void EndScope()
    {
        bool stillBusy;
        string nextMessage;

        lock (gate)
        {
            if (activeCount > 0)
            {
                activeCount--;
            }

            if (messages.Count > 0)
            {
                messages.Pop();
            }

            stillBusy = activeCount > 0;
            nextMessage = messages.Count > 0 ? messages.Peek() : DefaultMessage;
        }

        MainThread.BeginInvokeOnMainThread(() =>
        {
            Message = nextMessage;
            IsBusy = stillBusy;
        });
    }

    private sealed class LoadingScope(OverlayLoadingService owner) : IAsyncDisposable
    {
        private OverlayLoadingService? owner = owner;

        public ValueTask DisposeAsync()
        {
            var current = Interlocked.Exchange(ref owner, null);
            current?.EndScope();
            return ValueTask.CompletedTask;
        }
    }
}
