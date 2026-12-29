namespace PerfectFit.Client.MAUI.Services;

public sealed class TokenStorageOptions
{
    public const string SectionName = "TokenStorage";
    public string SecureStorageKey { get; set; } = string.Empty;
    public string WindowsFileName { get; set; } = string.Empty;
}
