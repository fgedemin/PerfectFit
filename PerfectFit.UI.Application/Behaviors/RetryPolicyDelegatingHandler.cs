using System;
using System.Collections.Generic;
using System.Linq;
using System.Net.Http;
using System.Text;
using System.Threading;
using System.Threading.Tasks;

namespace PerfectFit.UI.Application.Behaviors
{
    public class RetryPolicyDelegatingHandler : DelegatingHandler
    {
        private readonly int retryLimit = 3;

        public RetryPolicyDelegatingHandler(int retryLimit) : this(null, retryLimit) { }

        public RetryPolicyDelegatingHandler(HttpMessageHandler innerHandler, int retryLimit) : base(innerHandler)
        {
            this.retryLimit = retryLimit;
        }

        protected override async Task<HttpResponseMessage> SendAsync(HttpRequestMessage request, CancellationToken cancellationToken)
        {
            HttpResponseMessage response = null;

            for(int i = 0; i < retryLimit; i++)
            {
                response = await base.SendAsync(request, cancellationToken);

                if (response.IsSuccessStatusCode)
                    return response;
            }

            return response;
        }
    }
}
