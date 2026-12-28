using CommunityToolkit.Mvvm.ComponentModel;
using CommunityToolkit.Mvvm.Input;
using PerfectFit.Client.Core.Abstractions;
using PerfectFit.Client.Core.Models.Responses.Accounts;

namespace PerfectFit.Client.Core.ViewModels.Dashboard;

public sealed partial class AnthropometryViewModel(INavigationService navigation) : ObservableObject
{
    private List<Anthropometry> records = [];

    [ObservableProperty]
    public partial bool HasData { get; set; }

    [ObservableProperty]
    public partial Anthropometry LatestRecord { get; set; } = new();

    public void SetAnthropometries(List<Anthropometry>? records)
    {
        this.records = records ??[];
        var latest = this.records.OrderByDescending(e => e.DateRecorded).FirstOrDefault();
        HasData = latest is not null;
        LatestRecord = latest ?? new Anthropometry();
    }

    [RelayCommand]
    private Task RecordBmiAsync()
    {
        return navigation.PushAsync<RecordBmiViewModel>();
    }

    [RelayCommand]
    private Task ViewRecordsAsync()
    {
        return navigation.PushAsync<AnthropometriesViewModel, List<Anthropometry>>(records);
    }
}
