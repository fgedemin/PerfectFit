namespace PerfectFit.Client.Core.Abstractions;

public interface INavigationService
{
    Task PushAsync<TViewModel>(CancellationToken ct = default) where TViewModel : class;
    Task PushAsync<TViewModel, TParam>(TParam parameter, CancellationToken ct = default) where TViewModel : class;
    Task PopAsync(CancellationToken ct = default);
    Task NavigateToRouteAsync(string route, CancellationToken ct = default);
}
