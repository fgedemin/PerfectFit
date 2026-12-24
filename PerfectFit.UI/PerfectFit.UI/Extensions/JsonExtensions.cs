using System;
using System.Collections.Generic;
using System.Text;
using System.Text.Json;

namespace PerfectFit.UI.Extensions
{
    public static class JsonExtensions
    {
        public static bool JsonTryParse<T>(this string input, out T result) where T : class, new()
        {
            try
            {
                result = JsonSerializer.Deserialize<T>(input);

                if (result.Equals(new T()))
                    return false;

                return true;
            }
            catch (JsonException)
            {
                result = null;
                return false;
            }
        }
    }
}
