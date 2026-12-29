using CommunityToolkit.Mvvm.ComponentModel;
using Mediator;
using PerfectFit.Client.Core.Abstractions;
using PerfectFit.Client.Core.Http;

namespace PerfectFit.Client.Core.ViewModels;

public abstract partial class ViewModelBase : ObservableObject
{
    protected ISender Sender { get; }
    protected INavigationService Navigation { get; }
    protected INotifier Notifier { get; }
    protected ILoadingService Loading { get; }

    [ObservableProperty]
    public partial ViewLoadState CurrentState { get; set; }

    [ObservableProperty]
    public partial bool IsBusy { get; set; }

    [ObservableProperty]
    public partial string ErrorMessage { get; set; } = string.Empty;

    protected ViewModelBase(ISender sender, INavigationService navigation, INotifier notifier, ILoadingService loading)
    {
        Sender = sender;
        Navigation = navigation;
        Notifier = notifier;
        Loading = loading;
    }

    protected async Task<bool> ExecuteSafeAsync(Func<Task> func, string? loadingMessage = null, bool showOverlay = true, bool setErrorState = false)
    {
        var scope = default(IAsyncDisposable);

        try
        {
            IsBusy = true;
            ErrorMessage = string.Empty;

            if (showOverlay)
            {
                scope = await Loading.BeginScopeAsync(loadingMessage);
            }

            await func();

            return true;
        }
        catch (ApiException ex) when (ex.IsUnauthorized)
        {
            if (scope is not null)
            {
                await scope.DisposeAsync();
                scope = null;
            }

            await Notifier.ShowAsync(ex.Message, NotifierKind.Error);
            await Navigation.NavigateToRouteAsync("//LoginPage");

            return false;
        }
        catch (ApiException ex)
        {
            ErrorMessage = ex.Message;

            if (setErrorState)
            {
                CurrentState = ViewLoadState.Error;
            }
            else
            {
                await Notifier.ShowAsync(ex.Message, NotifierKind.Error);
            }

            return false;
        }
        catch (OperationCanceledException)
        {
            return false;
        }
        catch (Exception)
        {
            ErrorMessage = "An unexpected error occurred.";

            if (setErrorState)
            {
                CurrentState = ViewLoadState.Error;
            }
            else
            {
                await Notifier.ShowAsync(ErrorMessage, NotifierKind.Error);
            }

            return false;
        }
        finally
        {
            if (scope is not null)
            {
                await scope.DisposeAsync();
            }

            IsBusy = false;
        }
    }
}
