namespace PerfectFit.Application.Models.Responses
{
    public class ErrorResponse : Response
    {
        public ErrorStatus Status { get; }
        public string ErrorMessage { get; }

        internal ErrorResponse(ErrorStatus status, string errorMessage)
            : base()
            => (ErrorMessage, Status) = (errorMessage, status);
    }

    public enum ErrorStatus
    {
        BadRequest,
        NotFound,
        Unauthorized
    }
}
