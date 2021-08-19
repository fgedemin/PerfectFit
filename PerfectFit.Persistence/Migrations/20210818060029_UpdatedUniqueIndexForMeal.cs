using Microsoft.EntityFrameworkCore.Migrations;

namespace PerfectFit.Persistence.Migrations
{
    public partial class UpdatedUniqueIndexForMeal : Migration
    {
        protected override void Up(MigrationBuilder migrationBuilder)
        {
            migrationBuilder.DropIndex(
                name: "IX_Meals_MealType",
                table: "Meals");

            migrationBuilder.CreateIndex(
                name: "IX_Meals_MealType_DayOfWeek",
                table: "Meals",
                columns: new[] { "MealType", "DayOfWeek" },
                unique: true);
        }

        protected override void Down(MigrationBuilder migrationBuilder)
        {
            migrationBuilder.DropIndex(
                name: "IX_Meals_MealType_DayOfWeek",
                table: "Meals");

            migrationBuilder.CreateIndex(
                name: "IX_Meals_MealType",
                table: "Meals",
                column: "MealType",
                unique: true);
        }
    }
}
