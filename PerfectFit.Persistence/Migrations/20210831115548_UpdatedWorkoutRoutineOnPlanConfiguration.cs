using Microsoft.EntityFrameworkCore.Migrations;

namespace PerfectFit.Persistence.Migrations
{
    public partial class UpdatedWorkoutRoutineOnPlanConfiguration : Migration
    {
        protected override void Up(MigrationBuilder migrationBuilder)
        {
            migrationBuilder.DropPrimaryKey(
                name: "PK_WorkoutRoutineOnPlans",
                table: "WorkoutRoutineOnPlans");

            migrationBuilder.AddColumn<int>(
                name: "WorkoutRoutineOnPlanID",
                table: "WorkoutRoutineOnPlans",
                type: "int",
                nullable: false,
                defaultValue: 0)
                .Annotation("SqlServer:Identity", "1, 1");

            migrationBuilder.AddPrimaryKey(
                name: "PK_WorkoutRoutineOnPlans",
                table: "WorkoutRoutineOnPlans",
                column: "WorkoutRoutineOnPlanID");

            migrationBuilder.CreateIndex(
                name: "IX_WorkoutRoutineOnPlans_WorkoutPlanID",
                table: "WorkoutRoutineOnPlans",
                column: "WorkoutPlanID");
        }

        protected override void Down(MigrationBuilder migrationBuilder)
        {
            migrationBuilder.DropPrimaryKey(
                name: "PK_WorkoutRoutineOnPlans",
                table: "WorkoutRoutineOnPlans");

            migrationBuilder.DropIndex(
                name: "IX_WorkoutRoutineOnPlans_WorkoutPlanID",
                table: "WorkoutRoutineOnPlans");

            migrationBuilder.DropColumn(
                name: "WorkoutRoutineOnPlanID",
                table: "WorkoutRoutineOnPlans");

            migrationBuilder.AddPrimaryKey(
                name: "PK_WorkoutRoutineOnPlans",
                table: "WorkoutRoutineOnPlans",
                columns: new[] { "WorkoutPlanID", "WorkoutRoutineID" });
        }
    }
}
