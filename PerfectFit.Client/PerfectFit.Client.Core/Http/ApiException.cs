using System.Net;

namespace PerfectFit.Client.Core.Http;

public sealed class ApiException(HttpStatusCode statusCode, string message, Exception? innerException = null) : Exception(message, innerException)
{
    public HttpStatusCode StatusCode => statusCode;
    public bool IsUnauthorized => StatusCode is HttpStatusCode.Unauthorized;
    public bool IsNoContent => StatusCode is HttpStatusCode.NoContent;
}
