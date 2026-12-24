using Microsoft.EntityFrameworkCore.Migrations;

namespace PerfectFit.Persistence.Migrations
{
    public partial class UpdatedWorkoutDiscriminators : Migration
    {
        protected override void Up(MigrationBuilder migrationBuilder)
        {
            migrationBuilder.DropColumn(
                name: "activity_type",
                table: "WorkoutRoutines");

            migrationBuilder.DropColumn(
                name: "workout_routine_type",
                table: "WorkoutRoutines");

            migrationBuilder.AddColumn<int>(
                name: "RoutineType",
                table: "WorkoutRoutines",
                type: "int",
                nullable: false,
                defaultValue: 0);
        }

        protected override void Down(MigrationBuilder migrationBuilder)
        {
            migrationBuilder.DropColumn(
                name: "RoutineType",
                table: "WorkoutRoutines");

            migrationBuilder.AddColumn<string>(
                name: "activity_type",
                table: "WorkoutRoutines",
                type: "nvarchar(max)",
                nullable: true);

            migrationBuilder.AddColumn<string>(
                name: "workout_routine_type",
                table: "WorkoutRoutines",
                type: "nvarchar(max)",
                nullable: false,
                defaultValue: "");
        }
    }
}
