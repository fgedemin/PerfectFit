using System.Text.Json.Serialization;

namespace PerfectFit.Client.Core.Models.Responses.Accounts;

public sealed class Account
{
    [JsonPropertyName("anthropometries")]
    public List<Anthropometry> Anthropometries { get; set; } = [];

    [JsonPropertyName("personalInformation")]
    public PersonalInformation PersonalInformation { get; set; } = new();

    public static Account Default => new();
}
