using PerfectFit.Client.Core.Abstractions;

namespace PerfectFit.Client.MAUI.Services;

public sealed class PageRegistry
{
    private readonly Dictionary<Type, Type> vmToPage = [];

    public PageRegistry Register<TViewModel, TPage>()
        where TViewModel : class
        where TPage : Page
    {
        vmToPage[typeof(TViewModel)] = typeof(TPage);
        return this;
    }

    public Type ResolvePageType<TViewModel>()
        where TViewModel : class
    {
        if (vmToPage.TryGetValue(typeof(TViewModel), out var pageType))
        {
            return pageType;
        }

        throw new InvalidOperationException($"No Page type is registered for ViewModel '{typeof(TViewModel).FullName}'.");
    }
}

public sealed class ShellNavigationService(IServiceProvider serviceProvider, PageRegistry registry) : INavigationService
{
    public async Task PushAsync<TViewModel>(CancellationToken ct = default)
        where TViewModel : class
    {
        var page = default(Page);

        await MainThread.InvokeOnMainThreadAsync(async () =>
        {
            var pageType = registry.ResolvePageType<TViewModel>();
            page = (Page)serviceProvider.GetRequiredService(pageType);
            var nav = GetNavigation();
            if (nav is not null)
            {
                await nav.PushAsync(page);
            }
        });

        if (page?.BindingContext is INavigationAware aware)
        {
            await aware.OnNavigatedToAsync(ct);
        }
    }

    public async Task PushAsync<TViewModel, TParam>(TParam parameter, CancellationToken ct = default)
        where TViewModel : class
    {
        var page = default(Page);

        await MainThread.InvokeOnMainThreadAsync(async () =>
        {
            var pageType = registry.ResolvePageType<TViewModel>();
            page = (Page)serviceProvider.GetRequiredService(pageType);
            var nav = GetNavigation();
            if (nav is not null)
            {
                await nav.PushAsync(page);
            }
        });

        if (page?.BindingContext is INavigationAware<TParam> typedAware)
        {
            await typedAware.OnNavigatedToAsync(parameter, ct);
        }
        else if (page?.BindingContext is INavigationAware aware)
        {
            await aware.OnNavigatedToAsync(ct);
        }
    }

    public async Task PopAsync(CancellationToken ct = default)
    {
        var revealedPage = default(Page);

        await MainThread.InvokeOnMainThreadAsync(async () =>
        {
            var nav = GetNavigation();
            if (nav is { NavigationStack.Count: > 1 })
            {
                await nav.PopAsync();
                revealedPage = nav.NavigationStack.LastOrDefault();
            }
        });

        if (revealedPage?.BindingContext is INavigationAware aware)
        {
            await aware.OnNavigatedToAsync(ct);
        }
    }

    public Task NavigateToRouteAsync(string route, CancellationToken ct = default)
    {
        return MainThread.InvokeOnMainThreadAsync(async () =>
        {
            if (Shell.Current is not null)
            {
                await Shell.Current.GoToAsync(route);
            }
        });
    }

    private static INavigation? GetNavigation()
    {
        return Shell.Current?.Navigation ?? Application.Current?.Windows.FirstOrDefault()?.Page?.Navigation;
    }
}
