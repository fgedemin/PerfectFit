using System;
using System.Collections.Generic;

namespace PerfectFit.UI.Logic.Exceptions
{
    public class ApiException : Exception
    {
        public int StatusCode { get; set; }
        public string Response { get; set; }
        public IReadOnlyDictionary<string, IEnumerable<string>> Headers { get; set; }

        public ApiException(int statusCode, string message, IReadOnlyDictionary<string, IEnumerable<string>> headers)
            : base(message)
        {
            StatusCode = statusCode;
            Headers = headers;
        }

        public ApiException(string message, int statusCode, string response, IReadOnlyDictionary<string, IEnumerable<string>> headers, Exception innerException)
            : base($"{message}\n\nStatus: {statusCode}\nResponse: {(response == null ? "(null)" : response.Substring(0, response.Length >= 512 ? 512 : response.Length))}", innerException)
        {
            StatusCode = statusCode;
            Response = response;
            Headers = headers;
        }

        public override string ToString()
        {
            return string.Format($"HTTP Response: \n\n{Response}\n\n{base.ToString()}");
        }
    }

    public partial class ApiException<TResult> : ApiException
    {
        public TResult Result { get; }

        public ApiException(string message, int statusCode, string response, IReadOnlyDictionary<string, IEnumerable<string>> headers, TResult result, Exception innerException)
            : base(message, statusCode, response, headers, innerException)
        {
            Result = result;
        }
    }
}
