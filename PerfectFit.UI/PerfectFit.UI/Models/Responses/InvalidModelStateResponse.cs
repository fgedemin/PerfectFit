using System;
using System.Collections.Generic;
using System.Linq;
using System.Text;
using System.Text.Json.Serialization;

namespace PerfectFit.UI.Models.Responses
{
    public class InvalidModelStateResponse
    {
        [JsonPropertyName("type")]
        public string Type { get; set; }

        [JsonPropertyName("title")]
        public string Title { get; set; }

        [JsonPropertyName("status")]
        public int Status { get; set; }

        [JsonPropertyName("traceId")]
        public string TraceID { get; set; }

        [JsonPropertyName("errors")]
        public IDictionary<string, IEnumerable<string>> Errors { get; set; }

        public override string ToString()
        {
            var builder = new StringBuilder();

            foreach(var errors in Errors.SelectMany(x => x.Value))
            {
                builder.AppendLine($" - {errors}");
            }

            return builder.ToString();
        }

        public override bool Equals(object obj)
        {
            var imsr = obj as InvalidModelStateResponse;

            if (imsr is null)
                return false;

            return (Type == imsr.Type)
                && (Title == imsr.Title)
                && (Status == imsr.Status)
                && (TraceID == imsr.TraceID)
                && (Errors == imsr.Errors);
        }

        public override int GetHashCode()
        {
            const int prime = 397;

            var hashCode = (Type != null ? Type.GetHashCode() : 0);
            hashCode = (hashCode * prime) ^ (Title != null ? Title.GetHashCode() : 0);
            hashCode = (hashCode * prime) ^ Status.GetHashCode();
            hashCode = (hashCode * prime) ^ (TraceID != null ? TraceID.GetHashCode() : 0);
            hashCode = (hashCode * prime) ^ (Errors != null ? Errors.GetHashCode() : 0);

            return hashCode;
        }
    }
}
