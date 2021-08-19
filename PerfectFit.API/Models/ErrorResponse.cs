using System;
using System.Collections.Generic;
using System.Linq;
using System.Threading.Tasks;

namespace PerfectFit.API.Models
{
    public class ErrorResponse
    {
        public string ErrorMessage { get; }

        public ErrorResponse(string errorMessage)
            => ErrorMessage = errorMessage;
    }
}
