using PerfectFit.UI.Models.Enums;
using PerfectFit.UI.Models.Responses.Activities;
using System;
using System.Collections.Generic;
using System.Text;
using System.Text.Json;
using System.Text.Json.Serialization;

namespace PerfectFit.UI.Converters
{
    public class ActivityBaseClassConverter : JsonConverter<Activity>
    {
        public override Activity Read(ref Utf8JsonReader reader, Type typeToConvert, JsonSerializerOptions options)
        {
            Utf8JsonReader typeReader = reader;

            if (typeReader.TokenType != JsonTokenType.StartObject)
                throw new JsonException();

            while (typeReader.Read())
            {
                if (typeReader.TokenType != JsonTokenType.PropertyName)
                    throw new JsonException();

                string propertyName = typeReader.GetString();

                if (propertyName.Equals("activityType"))
                    break;

                typeReader.Skip();
            }

            if (!typeReader.Read() || typeReader.TokenType != JsonTokenType.Number)
                throw new JsonException();
            ActivityType activityType = (ActivityType)typeReader.GetInt32();


            Activity activity;

            switch (activityType)
            {
                case ActivityType.Meal:
                    activity = JsonSerializer.Deserialize(ref reader, typeof(MealActivity), options) as MealActivity;
                    break;
                case ActivityType.Workout:
                    activity = JsonSerializer.Deserialize(ref reader, typeof(WorkoutSessionActivity), options) as WorkoutSessionActivity;
                    break;
                default:
                    throw new NotSupportedException();
            }

            return activity;
        }

        public override void Write(Utf8JsonWriter writer, Activity value, JsonSerializerOptions options)
        {
            switch (value)
            {
                case MealActivity ma:
                    JsonSerializer.Serialize(writer, ma, options);
                    break;
                case WorkoutSessionActivity wsa:
                    JsonSerializer.Serialize(writer, wsa, options);
                    break;
                default:
                    throw new NotSupportedException();
            }

        }
    }
}
