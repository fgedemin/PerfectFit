using Microsoft.EntityFrameworkCore.Migrations;

namespace PerfectFit.Persistence.Migrations
{
    public partial class UpdatedConfigurations : Migration
    {
        protected override void Up(MigrationBuilder migrationBuilder)
        {
            migrationBuilder.DropIndex(
                name: "IX_Meals_MealPlanID",
                table: "Meals");

            migrationBuilder.DropIndex(
                name: "IX_Meals_MealType_DayOfWeek",
                table: "Meals");

            migrationBuilder.CreateIndex(
                name: "IX_Meals_MealPlanID_MealType_DayOfWeek",
                table: "Meals",
                columns: new[] { "MealPlanID", "MealType", "DayOfWeek" },
                unique: true);
        }

        protected override void Down(MigrationBuilder migrationBuilder)
        {
            migrationBuilder.DropIndex(
                name: "IX_Meals_MealPlanID_MealType_DayOfWeek",
                table: "Meals");

            migrationBuilder.CreateIndex(
                name: "IX_Meals_MealPlanID",
                table: "Meals",
                column: "MealPlanID");

            migrationBuilder.CreateIndex(
                name: "IX_Meals_MealType_DayOfWeek",
                table: "Meals",
                columns: new[] { "MealType", "DayOfWeek" },
                unique: true);
        }
    }
}
