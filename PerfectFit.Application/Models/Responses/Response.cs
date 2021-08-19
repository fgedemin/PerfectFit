namespace PerfectFit.Application.Models.Responses
{
    public abstract class Response
    {
        protected Response() { }

        public static Response Success(object result = null) 
            => new SuccessResponse(result ?? "Success");
        public static Response BadRequest(string errorMessage = null) 
            => new ErrorResponse(ErrorStatus.BadRequest, errorMessage);
        public static Response NotFound(string errorMessage = null)
            => new ErrorResponse(ErrorStatus.NotFound, errorMessage);
        public static Response Unauthorized(string errorMessage = null)
            => new ErrorResponse(ErrorStatus.Unauthorized, errorMessage);
    }
}
