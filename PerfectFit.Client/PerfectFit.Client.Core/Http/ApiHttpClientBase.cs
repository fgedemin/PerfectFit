using PerfectFit.Client.Core.Models.Responses.Errors;
using System.Net;
using System.Text;
using System.Text.Json;

namespace PerfectFit.Client.Core.Http;

public abstract class ApiHttpClientBase(HttpClient httpClient)
{
    protected static readonly JsonSerializerOptions SerializerOptions = new()
    {
        PropertyNameCaseInsensitive = true
    };

    protected HttpClient HttpClient { get; } = httpClient;

    protected async Task<string> SendForRawAsync(HttpMethod method, string relativeUri, object? payload = null, CancellationToken ct = default)
    {
        using var request = CreateRequest(method, relativeUri, payload);
        using var response = await HttpClient.SendAsync(request, ct);
        var rawJson = await response.Content.ReadAsStringAsync(ct);

        EnsureSuccess(response, rawJson);

        return rawJson;
    }

    protected async Task<T?> SendForJsonAsync<T>(HttpMethod method, string relativeUri, object? payload = null, CancellationToken ct = default)
    {
        var rawJson = await SendForRawAsync(method, relativeUri, payload, ct);

        if (string.IsNullOrWhiteSpace(rawJson))
        {
            return default;
        }

        return JsonSerializer.Deserialize<T>(rawJson, SerializerOptions);
    }

    protected static HttpRequestMessage CreateRequest(HttpMethod method, string relativeUri, object? payload = null)
    {
        var request = new HttpRequestMessage(method, relativeUri);

        if (payload is not null)
        {
            var json = JsonSerializer.Serialize(payload, SerializerOptions);
            request.Content = new StringContent(json, Encoding.UTF8, "application/json");
        }

        return request;
    }

    protected static void EnsureSuccess(HttpResponseMessage response, string rawJson)
    {
        if (response.IsSuccessStatusCode)
        {
            return;
        }

        switch (response.StatusCode)
        {
            case HttpStatusCode.Unauthorized:
                throw new ApiException(response.StatusCode, "Session expired. Please log in again.");

            case HttpStatusCode.BadRequest:
                if (TryParseErrorMessage(rawJson, out var parsedMessage))
                {
                    throw new ApiException(response.StatusCode, parsedMessage);
                }

                throw new ApiException(response.StatusCode, "The request was invalid. Please check your input.");

            default:
                if (TryParseErrorMessage(rawJson, out var fallbackMessage))
                {
                    throw new ApiException(response.StatusCode, fallbackMessage);
                }

                throw new ApiException(response.StatusCode, $"Request failed with status {(int)response.StatusCode}.");
        }
    }

    private static bool TryParseErrorMessage(string rawJson, out string message)
    {
        message = string.Empty;

        if (string.IsNullOrWhiteSpace(rawJson))
        {
            return false;
        }

        try
        {
            var invalidModel = JsonSerializer.Deserialize<InvalidModelStateResponse>(rawJson, SerializerOptions);

            if (invalidModel?.Errors is { Count: > 0 })
            {
                message = invalidModel.ToString();
                return string.IsNullOrWhiteSpace(message) is false;
            }
        }
        catch (JsonException)
        {

        }

        try
        {
            var error = JsonSerializer.Deserialize<ErrorResponse>(rawJson, SerializerOptions);

            if (string.IsNullOrWhiteSpace(error?.ErrorMessage) is false)
            {
                message = error.ErrorMessage;
                return true;
            }
        }
        catch (JsonException)
        {

        }

        return false;
    }
}
