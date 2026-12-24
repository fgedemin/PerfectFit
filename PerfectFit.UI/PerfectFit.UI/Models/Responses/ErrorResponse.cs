using System.Text.Json.Serialization;

namespace PerfectFit.UI.Models.Responses
{
    public class ErrorResponse
    {
        [JsonPropertyName("errorMessage")]
        public string ErrorMessage { get; set; }

        public override bool Equals(object obj)
        {
            var er = obj as ErrorResponse;

            if (er is null)
                return false;

            return ErrorMessage == er.ErrorMessage;
        }

        public override int GetHashCode()
        {
            return ErrorMessage.GetHashCode();
        }
    }
}
