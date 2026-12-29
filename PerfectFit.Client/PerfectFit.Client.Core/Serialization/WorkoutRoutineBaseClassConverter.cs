using PerfectFit.Client.Core.Models;
using PerfectFit.Client.Core.Models.Responses.WorkoutPlans;
using System.Text.Json;
using System.Text.Json.Serialization;

namespace PerfectFit.Client.Core.Serialization;

public sealed class WorkoutRoutineBaseClassConverter : JsonConverter<WorkoutRoutine>
{
    public override WorkoutRoutine? Read(ref Utf8JsonReader reader, Type typeToConvert, JsonSerializerOptions options)
    {
        var typeReader = reader;

        if (typeReader.TokenType != JsonTokenType.StartObject)
        {
            throw new JsonException("Expected start of object for WorkoutRoutine.");
        }

        while (typeReader.Read())
        {
            if (typeReader.TokenType != JsonTokenType.PropertyName)
            {
                throw new JsonException("Expected property name while reading WorkoutRoutine.");
            }

            var propertyName = typeReader.GetString();

            if (string.Equals(propertyName, "routineType", StringComparison.Ordinal))
            {
                break;
            }

            typeReader.Skip();
        }

        if (typeReader.Read() is false || typeReader.TokenType != JsonTokenType.Number)
        {
            throw new JsonException("Missing or invalid numeric routineType discriminator.");
        }

        var routineType = (RoutineType)typeReader.GetInt32();

        return routineType switch
        {
            RoutineType.Rest => JsonSerializer.Deserialize<RestWorkoutRoutine>(ref reader, options),
            RoutineType.Warmup => JsonSerializer.Deserialize<WarmupWorkoutRoutine>(ref reader, options),
            RoutineType.Main => JsonSerializer.Deserialize<MainWorkoutRoutine>(ref reader, options),
            _ => throw new NotSupportedException($"Unsupported RoutineType '{routineType}'.")
        };
    }

    public override void Write(Utf8JsonWriter writer, WorkoutRoutine value, JsonSerializerOptions options)
    {
        switch (value)
        {
            case RestWorkoutRoutine rest:
                JsonSerializer.Serialize(writer, rest, options);
                break;
            case WarmupWorkoutRoutine warmup:
                JsonSerializer.Serialize(writer, warmup, options);
                break;
            case MainWorkoutRoutine main:
                JsonSerializer.Serialize(writer, main, options);
                break;
            default:
                throw new NotSupportedException($"Unsupported WorkoutRoutine runtime type '{value.GetType().Name}'.");
        }
    }
}
