using PerfectFit.Client.Core.Models;
using PerfectFit.Client.Core.Models.Responses.Activities;
using System.Text.Json;
using System.Text.Json.Serialization;

namespace PerfectFit.Client.Core.Serialization;

public sealed class ActivityBaseClassConverter : JsonConverter<Activity>
{
    public override Activity? Read(ref Utf8JsonReader reader, Type typeToConvert, JsonSerializerOptions options)
    {
        var typeReader = reader;

        if (typeReader.TokenType != JsonTokenType.StartObject)
        {
            throw new JsonException("Expected start of object for Activity.");
        }

        while (typeReader.Read())
        {
            if (typeReader.TokenType != JsonTokenType.PropertyName)
            {
                throw new JsonException("Expected property name while reading Activity.");
            }

            var propertyName = typeReader.GetString();

            if (string.Equals(propertyName, "activityType", StringComparison.Ordinal))
            {
                break;
            }

            typeReader.Skip();
        }

        if (!typeReader.Read() || typeReader.TokenType != JsonTokenType.Number)
        {
            throw new JsonException("Missing or invalid numeric activityType discriminator.");
        }

        var activityType = (ActivityType)typeReader.GetInt32();

        return activityType switch
        {
            ActivityType.Meal => JsonSerializer.Deserialize<MealActivity>(ref reader, options),
            ActivityType.Workout => JsonSerializer.Deserialize<WorkoutSessionActivity>(ref reader, options),
            _ => throw new NotSupportedException($"Unsupported ActivityType '{activityType}'.")
        };
    }

    public override void Write(Utf8JsonWriter writer, Activity value, JsonSerializerOptions options)
    {
        switch (value)
        {
            case MealActivity mealActivity:
                JsonSerializer.Serialize(writer, mealActivity, options);
                break;
            case WorkoutSessionActivity workoutSessionActivity:
                JsonSerializer.Serialize(writer, workoutSessionActivity, options);
                break;
            default:
                throw new NotSupportedException($"Unsupported Activity runtime type '{value.GetType().Name}'.");
        }
    }
}
