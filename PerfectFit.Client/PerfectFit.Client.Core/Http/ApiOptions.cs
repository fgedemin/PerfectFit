namespace PerfectFit.Client.Core.Http;

public sealed class ApiOptions
{
    public const string SectionName = "ApiOptions";
    public string BaseUrl { get; set; } = "http://localhost:5000/";
}
