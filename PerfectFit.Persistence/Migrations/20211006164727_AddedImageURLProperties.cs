using Microsoft.EntityFrameworkCore.Migrations;

namespace PerfectFit.Persistence.Migrations
{
    public partial class AddedImageURLProperties : Migration
    {
        protected override void Up(MigrationBuilder migrationBuilder)
        {
            migrationBuilder.DropColumn(
                name: "ImageLink",
                table: "WorkoutPlans");

            migrationBuilder.DropColumn(
                name: "ImageLink",
                table: "MealPlans");

            migrationBuilder.RenameColumn(
                name: "GIF",
                table: "Workouts",
                newName: "GifURL");

            migrationBuilder.AddColumn<string>(
                name: "ImageURL",
                table: "WorkoutPlans",
                type: "nvarchar(2048)",
                maxLength: 2048,
                nullable: true);

            migrationBuilder.AddColumn<string>(
                name: "ImageURL",
                table: "MealPlans",
                type: "nvarchar(2048)",
                maxLength: 2048,
                nullable: true);

            migrationBuilder.AddColumn<string>(
                name: "ImageURL",
                table: "Coaches",
                type: "nvarchar(2048)",
                maxLength: 2048,
                nullable: true);
        }

        protected override void Down(MigrationBuilder migrationBuilder)
        {
            migrationBuilder.DropColumn(
                name: "ImageURL",
                table: "WorkoutPlans");

            migrationBuilder.DropColumn(
                name: "ImageURL",
                table: "MealPlans");

            migrationBuilder.DropColumn(
                name: "ImageURL",
                table: "Coaches");

            migrationBuilder.RenameColumn(
                name: "GifURL",
                table: "Workouts",
                newName: "GIF");

            migrationBuilder.AddColumn<string>(
                name: "ImageLink",
                table: "WorkoutPlans",
                type: "nvarchar(max)",
                nullable: true);

            migrationBuilder.AddColumn<string>(
                name: "ImageLink",
                table: "MealPlans",
                type: "nvarchar(max)",
                nullable: false,
                defaultValue: "");
        }
    }
}
