namespace PerfectFit.Client.Core.Abstractions;

public interface INavigationAware
{
    Task OnNavigatedToAsync(CancellationToken ct = default);
}

public interface INavigationAware<in TParam>
{
    Task OnNavigatedToAsync(TParam parameter, CancellationToken ct = default);
}
