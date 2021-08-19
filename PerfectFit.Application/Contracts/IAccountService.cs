using PerfectFit.Application.Models.Requests.Accounts;
using PerfectFit.Application.Models.Responses;
using System;
using System.Collections.Generic;
using System.Linq;
using System.Text;
using System.Threading;
using System.Threading.Tasks;

namespace PerfectFit.Application.Contracts
{
    public interface IAccountService
    {
        Task<Response> UpdatePasswordAsync(Guid accountID, UpdatePasswordRequest request, CancellationToken cancellationToken = default);
        Task<Response> UpdatePersonalInformationAsync(Guid accountID, UpdatePersonalInformationRequest request, CancellationToken cancellationToken = default);
        Task<Response> AddAnthropometryRecord(Guid accountID, AddAnthropometryRequest request, CancellationToken cancellationToken = default);
    }
}
