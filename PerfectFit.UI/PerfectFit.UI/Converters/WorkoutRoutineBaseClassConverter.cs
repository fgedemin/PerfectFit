using PerfectFit.UI.Models;
using PerfectFit.UI.Models.Enums;
using PerfectFit.UI.Models.Responses.WorkoutPlans;
using System;
using System.Collections.Generic;
using System.Text;
using System.Text.Json;
using System.Text.Json.Serialization;

namespace PerfectFit.UI.Converters
{
    public class WorkoutRoutineBaseClassConverter : JsonConverter<WorkoutRoutine>
    { 
        public override WorkoutRoutine Read(ref Utf8JsonReader reader, Type typeToConvert, JsonSerializerOptions options)
        {
            Utf8JsonReader typeReader = reader;

            if (typeReader.TokenType != JsonTokenType.StartObject)
                throw new JsonException();

            while (typeReader.Read())
            {
                if (typeReader.TokenType != JsonTokenType.PropertyName)
                    throw new JsonException();

                string propertyName = typeReader.GetString();

                if (propertyName.Equals("routineType"))
                    break;

                typeReader.Skip();
            }

            if (!typeReader.Read() || typeReader.TokenType != JsonTokenType.Number)
                throw new JsonException();
            RoutineType routineType = (RoutineType)typeReader.GetInt32();


            WorkoutRoutine workoutRoutine;

            switch (routineType)
            {
                case RoutineType.Rest:
                    workoutRoutine = JsonSerializer.Deserialize(ref reader, typeof(RestWorkoutRoutine), options) as RestWorkoutRoutine;
                    break;
                case RoutineType.Warmup:
                    workoutRoutine = JsonSerializer.Deserialize(ref reader, typeof(WarmupWorkoutRoutine), options) as WarmupWorkoutRoutine;
                    break;
                case RoutineType.Main:
                    workoutRoutine = JsonSerializer.Deserialize(ref reader, typeof(MainWorkoutRoutine), options) as MainWorkoutRoutine;
                    break;
                default:
                    throw new NotSupportedException();
            }

            return workoutRoutine;
        }

        public override void Write(Utf8JsonWriter writer, WorkoutRoutine value, JsonSerializerOptions options)
        {
            switch (value)
            {
                case RestWorkoutRoutine rwr:
                    JsonSerializer.Serialize(writer, rwr, options);
                    break;
                case WarmupWorkoutRoutine wwr:
                    JsonSerializer.Serialize(writer, wwr, options);
                    break;
                case MainWorkoutRoutine mwr:
                    JsonSerializer.Serialize(writer, mwr, options);
                    break;
                default:
                    throw new NotSupportedException();
            }

        }
    }
}
