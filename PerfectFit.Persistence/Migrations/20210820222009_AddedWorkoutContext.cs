using System;
using Microsoft.EntityFrameworkCore.Migrations;

namespace PerfectFit.Persistence.Migrations
{
    public partial class AddedWorkoutContext : Migration
    {
        protected override void Up(MigrationBuilder migrationBuilder)
        {
            migrationBuilder.DropTable(
                name: "CalorieTrackers");

            migrationBuilder.RenameColumn(
                name: "Amount",
                table: "Servings",
                newName: "Factor");

            migrationBuilder.AddColumn<string>(
                name: "ImageLink",
                table: "MealPlans",
                type: "nvarchar(max)",
                nullable: false,
                defaultValue: "");

            migrationBuilder.CreateTable(
                name: "WorkoutPlans",
                columns: table => new
                {
                    WorkoutPlanID = table.Column<Guid>(type: "uniqueidentifier", nullable: false)
                },
                constraints: table =>
                {
                    table.PrimaryKey("PK_WorkoutPlans", x => x.WorkoutPlanID);
                });

            migrationBuilder.CreateTable(
                name: "Workouts",
                columns: table => new
                {
                    WorkoutID = table.Column<Guid>(type: "uniqueidentifier", nullable: false),
                    Name = table.Column<string>(type: "nvarchar(64)", maxLength: 64, nullable: false),
                    GIF = table.Column<string>(type: "nvarchar(2048)", maxLength: 2048, nullable: false)
                },
                constraints: table =>
                {
                    table.PrimaryKey("PK_Workouts", x => x.WorkoutID);
                });

            migrationBuilder.CreateTable(
                name: "WorkoutSessions",
                columns: table => new
                {
                    WorkoutSessionID = table.Column<Guid>(type: "uniqueidentifier", nullable: false)
                },
                constraints: table =>
                {
                    table.PrimaryKey("PK_WorkoutSessions", x => x.WorkoutSessionID);
                });

            migrationBuilder.CreateTable(
                name: "CoachPreferredWorkoutPlans",
                columns: table => new
                {
                    CoachID = table.Column<Guid>(type: "uniqueidentifier", nullable: false),
                    WorkoutPlanID = table.Column<Guid>(type: "uniqueidentifier", nullable: false)
                },
                constraints: table =>
                {
                    table.PrimaryKey("PK_CoachPreferredWorkoutPlans", x => new { x.CoachID, x.WorkoutPlanID });
                    table.ForeignKey(
                        name: "FK_CoachPreferredWorkoutPlans_Coaches_CoachID",
                        column: x => x.CoachID,
                        principalTable: "Coaches",
                        principalColumn: "CoachID",
                        onDelete: ReferentialAction.Cascade);
                    table.ForeignKey(
                        name: "FK_CoachPreferredWorkoutPlans_WorkoutPlans_WorkoutPlanID",
                        column: x => x.WorkoutPlanID,
                        principalTable: "WorkoutPlans",
                        principalColumn: "WorkoutPlanID",
                        onDelete: ReferentialAction.Cascade);
                });

            migrationBuilder.CreateTable(
                name: "WorkoutRoutines",
                columns: table => new
                {
                    WorkoutRoutineID = table.Column<Guid>(type: "uniqueidentifier", nullable: false),
                    Duration = table.Column<int>(type: "int", nullable: false),
                    activity_type = table.Column<string>(type: "nvarchar(max)", nullable: true),
                    workout_routine_type = table.Column<string>(type: "nvarchar(max)", nullable: false),
                    WorkoutID = table.Column<Guid>(type: "uniqueidentifier", nullable: true),
                    CaloriesBurned = table.Column<double>(type: "float", nullable: true),
                    Sets = table.Column<int>(type: "int", nullable: true)
                },
                constraints: table =>
                {
                    table.PrimaryKey("PK_WorkoutRoutines", x => x.WorkoutRoutineID);
                    table.ForeignKey(
                        name: "FK_WorkoutRoutines_Workouts_WorkoutID",
                        column: x => x.WorkoutID,
                        principalTable: "Workouts",
                        principalColumn: "WorkoutID",
                        onDelete: ReferentialAction.Cascade);
                });

            migrationBuilder.CreateTable(
                name: "Activities",
                columns: table => new
                {
                    ActivityID = table.Column<Guid>(type: "uniqueidentifier", nullable: false),
                    DateRecorded = table.Column<DateTime>(type: "datetime", nullable: false),
                    AccountID = table.Column<Guid>(type: "uniqueidentifier", nullable: false),
                    ActivityType = table.Column<string>(type: "nvarchar(max)", nullable: false),
                    MealID = table.Column<Guid>(type: "uniqueidentifier", nullable: true),
                    WorkoutSessionID = table.Column<Guid>(type: "uniqueidentifier", nullable: true)
                },
                constraints: table =>
                {
                    table.PrimaryKey("PK_Activities", x => x.ActivityID);
                    table.ForeignKey(
                        name: "FK_Activities_Accounts_AccountID",
                        column: x => x.AccountID,
                        principalTable: "Accounts",
                        principalColumn: "AccountID",
                        onDelete: ReferentialAction.Cascade);
                    table.ForeignKey(
                        name: "FK_Activities_Meals_MealID",
                        column: x => x.MealID,
                        principalTable: "Meals",
                        principalColumn: "MealID",
                        onDelete: ReferentialAction.Cascade);
                    table.ForeignKey(
                        name: "FK_Activities_WorkoutSessions_WorkoutSessionID",
                        column: x => x.WorkoutSessionID,
                        principalTable: "WorkoutSessions",
                        principalColumn: "WorkoutSessionID",
                        onDelete: ReferentialAction.Cascade);
                });

            migrationBuilder.CreateTable(
                name: "WorkoutRoutineOnPlans",
                columns: table => new
                {
                    WorkoutPlanID = table.Column<Guid>(type: "uniqueidentifier", nullable: false),
                    WorkoutRoutineID = table.Column<Guid>(type: "uniqueidentifier", nullable: false)
                },
                constraints: table =>
                {
                    table.PrimaryKey("PK_WorkoutRoutineOnPlans", x => new { x.WorkoutPlanID, x.WorkoutRoutineID });
                    table.ForeignKey(
                        name: "FK_WorkoutRoutineOnPlans_WorkoutPlans_WorkoutPlanID",
                        column: x => x.WorkoutPlanID,
                        principalTable: "WorkoutPlans",
                        principalColumn: "WorkoutPlanID",
                        onDelete: ReferentialAction.Cascade);
                    table.ForeignKey(
                        name: "FK_WorkoutRoutineOnPlans_WorkoutRoutines_WorkoutRoutineID",
                        column: x => x.WorkoutRoutineID,
                        principalTable: "WorkoutRoutines",
                        principalColumn: "WorkoutRoutineID",
                        onDelete: ReferentialAction.Cascade);
                });

            migrationBuilder.CreateTable(
                name: "WorkoutSessionDetails",
                columns: table => new
                {
                    WorkoutSessionDetailsID = table.Column<int>(type: "int", nullable: false)
                        .Annotation("SqlServer:Identity", "1, 1"),
                    WorkoutRoutineID = table.Column<Guid>(type: "uniqueidentifier", nullable: false),
                    Duration = table.Column<int>(type: "int", nullable: false),
                    WorkoutSessionID = table.Column<Guid>(type: "uniqueidentifier", nullable: false)
                },
                constraints: table =>
                {
                    table.PrimaryKey("PK_WorkoutSessionDetails", x => x.WorkoutSessionDetailsID);
                    table.ForeignKey(
                        name: "FK_WorkoutSessionDetails_WorkoutRoutines_WorkoutRoutineID",
                        column: x => x.WorkoutRoutineID,
                        principalTable: "WorkoutRoutines",
                        principalColumn: "WorkoutRoutineID",
                        onDelete: ReferentialAction.Cascade);
                    table.ForeignKey(
                        name: "FK_WorkoutSessionDetails_WorkoutSessions_WorkoutSessionID",
                        column: x => x.WorkoutSessionID,
                        principalTable: "WorkoutSessions",
                        principalColumn: "WorkoutSessionID",
                        onDelete: ReferentialAction.Cascade);
                });

            migrationBuilder.CreateIndex(
                name: "IX_Activities_AccountID",
                table: "Activities",
                column: "AccountID");

            migrationBuilder.CreateIndex(
                name: "IX_Activities_MealID",
                table: "Activities",
                column: "MealID");

            migrationBuilder.CreateIndex(
                name: "IX_Activities_WorkoutSessionID",
                table: "Activities",
                column: "WorkoutSessionID");

            migrationBuilder.CreateIndex(
                name: "IX_CoachPreferredWorkoutPlans_WorkoutPlanID",
                table: "CoachPreferredWorkoutPlans",
                column: "WorkoutPlanID");

            migrationBuilder.CreateIndex(
                name: "IX_WorkoutRoutineOnPlans_WorkoutRoutineID",
                table: "WorkoutRoutineOnPlans",
                column: "WorkoutRoutineID");

            migrationBuilder.CreateIndex(
                name: "IX_WorkoutRoutines_WorkoutID",
                table: "WorkoutRoutines",
                column: "WorkoutID");

            migrationBuilder.CreateIndex(
                name: "IX_WorkoutSessionDetails_WorkoutRoutineID",
                table: "WorkoutSessionDetails",
                column: "WorkoutRoutineID");

            migrationBuilder.CreateIndex(
                name: "IX_WorkoutSessionDetails_WorkoutSessionID",
                table: "WorkoutSessionDetails",
                column: "WorkoutSessionID");
        }

        protected override void Down(MigrationBuilder migrationBuilder)
        {
            migrationBuilder.DropTable(
                name: "Activities");

            migrationBuilder.DropTable(
                name: "CoachPreferredWorkoutPlans");

            migrationBuilder.DropTable(
                name: "WorkoutRoutineOnPlans");

            migrationBuilder.DropTable(
                name: "WorkoutSessionDetails");

            migrationBuilder.DropTable(
                name: "WorkoutPlans");

            migrationBuilder.DropTable(
                name: "WorkoutRoutines");

            migrationBuilder.DropTable(
                name: "WorkoutSessions");

            migrationBuilder.DropTable(
                name: "Workouts");

            migrationBuilder.DropColumn(
                name: "ImageLink",
                table: "MealPlans");

            migrationBuilder.RenameColumn(
                name: "Factor",
                table: "Servings",
                newName: "Amount");

            migrationBuilder.CreateTable(
                name: "CalorieTrackers",
                columns: table => new
                {
                    CalorieTrackerID = table.Column<Guid>(type: "uniqueidentifier", nullable: false),
                    AccountID = table.Column<Guid>(type: "uniqueidentifier", nullable: false),
                    CalorieTrackerType = table.Column<string>(type: "nvarchar(max)", nullable: false),
                    DateRecorded = table.Column<DateTime>(type: "datetime", nullable: false),
                    MealID = table.Column<Guid>(type: "uniqueidentifier", nullable: true)
                },
                constraints: table =>
                {
                    table.PrimaryKey("PK_CalorieTrackers", x => x.CalorieTrackerID);
                    table.ForeignKey(
                        name: "FK_CalorieTrackers_Accounts_AccountID",
                        column: x => x.AccountID,
                        principalTable: "Accounts",
                        principalColumn: "AccountID",
                        onDelete: ReferentialAction.Cascade);
                    table.ForeignKey(
                        name: "FK_CalorieTrackers_Meals_MealID",
                        column: x => x.MealID,
                        principalTable: "Meals",
                        principalColumn: "MealID",
                        onDelete: ReferentialAction.Cascade);
                });

            migrationBuilder.CreateIndex(
                name: "IX_CalorieTrackers_AccountID",
                table: "CalorieTrackers",
                column: "AccountID");

            migrationBuilder.CreateIndex(
                name: "IX_CalorieTrackers_MealID",
                table: "CalorieTrackers",
                column: "MealID");
        }
    }
}
