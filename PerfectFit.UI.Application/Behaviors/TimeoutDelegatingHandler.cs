using System;
using System.Collections.Generic;
using System.Linq;
using System.Net.Http;
using System.Text;
using System.Threading;
using System.Threading.Tasks;

namespace PerfectFit.UI.Application.Behaviors
{
    public class TimeoutDelegatingHandler : DelegatingHandler
    {
        private readonly TimeSpan timeout = TimeSpan.FromSeconds(120);

        public TimeoutDelegatingHandler(TimeSpan timeout) : this(null, timeout)
        {
            
        }

        public TimeoutDelegatingHandler(HttpMessageHandler innerHandler, TimeSpan timeout) : base(innerHandler)
        {
            this.timeout = timeout;
        }

        protected override async Task<HttpResponseMessage> SendAsync(HttpRequestMessage request, CancellationToken cancellationToken)
        {
            using var linkedCancellationSource = CancellationTokenSource.CreateLinkedTokenSource(cancellationToken);

            linkedCancellationSource.CancelAfter(timeout);

            try
            {
                return await base.SendAsync(request, linkedCancellationSource.Token);
            }
            catch(OperationCanceledException ex)
            {
                if (!cancellationToken.IsCancellationRequested)
                {
                    throw new TimeoutException("The requested timed out.", ex);
                }
                throw;
            }
        }
    }
}
