namespace PerfectFit.Application.Models.Responses
{
    public class SuccessResponse : Response
    {
        public object Result { get; }

        internal SuccessResponse(object result) : base()
            => Result = result;
    }
}
