namespace PerfectFit.Client.Core.Abstractions;

public enum NotifierKind
{
    Info,
    Success,
    Error
}

public interface INotifier
{
    Task ShowAsync(string message, NotifierKind kind = NotifierKind.Info);
}
