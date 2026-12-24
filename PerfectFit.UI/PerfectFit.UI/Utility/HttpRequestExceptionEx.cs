using System;
using System.Collections.Generic;
using System.Net;
using System.Net.Http;
using System.Text;

namespace PerfectFit.UI.Utility
{
    public class HttpRequestExceptionEx : HttpRequestException
    {
        public HttpStatusCode StatusCode { get; }

        public HttpRequestExceptionEx(HttpStatusCode statusCode, string message) : this (statusCode, message, null) { }
        public HttpRequestExceptionEx(HttpStatusCode statusCode, string message, Exception innerException) : base(message, innerException)
        {
            StatusCode = statusCode;
        }
    }
}
