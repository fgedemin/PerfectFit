namespace PerfectFit.Persistence.Constants
{
    internal static class EntityTypeConfigurationConstants
    {
        public const int LENGTH_256 = 256;
        public const int LENGTH_64 = 64;
        public const int LENGTH_32 = 32;
        public const int LENGTH_1 = 1;

        public const string ACCOUNTS_TABLE = "Accounts";
        public const string ACCOUNT_ID = "AccountID";

        public const string COACHES_TABLE = "Coaches";
        public const string COACH_ID = "CoachID";

        public const string ACCOUNT_REFRESH_TOKENS_TABLE = "AccountRefreshTokens";
        public const string ACCOUNT_REFRESH_TOKEN_ID = "AccountRefreshTokenID";
        public const string REFRESH_TOKENS_FIELD = "refreshTokens";

        public const string PERSONAL_INFORMATION_FIELD = "personalInformation";

        public const string ACCOUNT_ANTHROPOMETRIES_TABLE = "AccountAnthropometries";
        public const string ACCOUNT_ANTHROPOMETRY_ID = "AccountAnthropometryID";
        public const string ANTHROPOMETRIES_FIELD = "anthropometries";

        public const string FOODS_TABLE = "Foods";
        public const string FOOD_ID = "FoodID";

        public const string MEAL_PLANS_TABLE = "MealPlans";
        public const string MEAL_PLAN_ID = "MealPlanID";

        public const string MEALS_TABLE = "Meals";
        public const string MEAL_ID = "MealID";

        public const string SERVINGS_TABLE = "Servings";
        public const string SERVING_ID = "ServingID";

        public const string RATINGS_TABLE = "Ratings";
        public const string RATING_ID = "RatingID";

        // Account
        public const string EMAIL_ADDRESS = "EmailAddress";
        public const string PASSWORD = "Password";

        // Personal Information
        public const string FULL_NAME = "FullName";
        public const string GENDER = "Gender";
        public const string BIRTH_DATE = "BirthDate";

        // Anthropometry
        public const string HEIGHT = "Height";
        public const string WEIGHT = "Weight";
        public const string DATE_RECORDED = "DateRecorded";

        // Foods
        public const string CARBOHYDRATES = "Carbohydrates";
        public const string PROTEINS = "Proteins";
        public const string FATS = "Fats";

        // Meals
        public const string MEAL_TYPE = "MealType";
        public const string DAYS_OF_WEEK = "DaysOfWeek";

        // Ratings
        public const string RATINGS_DISCRIMINATOR = "RatingType";
        public const string RATINGS_COACH_DISCRIMINATOR = "coach";
        public const string RATINGS_MEAL_PLAN_DISCRIMINATOR = "meal_plan";

        // Globals
        public const string NAME = "Name";
        public const string DESCRIPTION = "Description";
        public const string VALUE = "Value";
        public const string AMOUNT = "Amount";
    }
}
