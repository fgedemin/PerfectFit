using CommunityToolkit.Mvvm.ComponentModel;
using CommunityToolkit.Mvvm.Input;
using Mediator;
using PerfectFit.Client.Core.Abstractions;
using PerfectFit.Client.Core.Features.Account;
using PerfectFit.Client.Core.Features.MealPlans;
using PerfectFit.Client.Core.ViewModels.MealPlans;
using AccountModel = PerfectFit.Client.Core.Models.Responses.Accounts.Account;

namespace PerfectFit.Client.Core.ViewModels.Dashboard;

public sealed partial class DashboardViewModel(ISender sender, INavigationService navigation, INotifier notifier, ILoadingService loading, PersonalInformationViewModel personalInfo, AnthropometryViewModel anthropometry) : ViewModelBase(sender, navigation, notifier, loading), INavigationAware
{
    [ObservableProperty]
    public partial AccountModel Account { get; set; } = AccountModel.Default;

    [ObservableProperty]
    public partial bool HasMealPlanSelected { get; set; }

    public PersonalInformationViewModel PersonalInfo { get; } = personalInfo;
    public AnthropometryViewModel Anthropometry { get; } = anthropometry;

    Task INavigationAware.OnNavigatedToAsync(CancellationToken _)
    {
        return LoadAccountCommand.ExecuteAsync(null);
    }

    [RelayCommand]
    private async Task LoadAccountAsync()
    {
        CurrentState = ViewLoadState.Loading;

        var ok = await ExecuteSafeAsync(
            async () =>
            {
                var account = await Sender.Send(new GetAccountQuery());
                var selectedMealPlan = await Sender.Send(new GetSelectedMealPlanQuery());

                Account = account;
                HasMealPlanSelected = selectedMealPlan is not null;

                PersonalInfo.SetPersonalInformation(account.PersonalInformation);
                Anthropometry.SetAnthropometries(account.Anthropometries);
            },
            showOverlay: false,
            setErrorState: true);

        if (ok)
        {
            CurrentState = ViewLoadState.None;
        }
    }

    [RelayCommand]
    private Task ViewMealsTodayAsync()
    {
        return Navigation.PushAsync<MealsTodayViewModel>();
    }

    [RelayCommand]
    private Task ViewActivitiesAsync()
    {
        return Navigation.PushAsync<ActivityViewModel>();
    }
}
