using System;
using Microsoft.EntityFrameworkCore.Migrations;

namespace PerfectFit.Persistence.Migrations
{
    public partial class UpdatedCoachMealPlanRelationship : Migration
    {
        protected override void Up(MigrationBuilder migrationBuilder)
        {
            migrationBuilder.DropTable(
                name: "CoachMealPlan");

            migrationBuilder.CreateTable(
                name: "CoachPreferredMealPlans",
                columns: table => new
                {
                    CoachID = table.Column<Guid>(type: "uniqueidentifier", nullable: false),
                    MealPlanID = table.Column<Guid>(type: "uniqueidentifier", nullable: false)
                },
                constraints: table =>
                {
                    table.PrimaryKey("PK_CoachPreferredMealPlans", x => new { x.CoachID, x.MealPlanID });
                    table.ForeignKey(
                        name: "FK_CoachPreferredMealPlans_Coaches_CoachID",
                        column: x => x.CoachID,
                        principalTable: "Coaches",
                        principalColumn: "CoachID",
                        onDelete: ReferentialAction.Cascade);
                    table.ForeignKey(
                        name: "FK_CoachPreferredMealPlans_MealPlans_MealPlanID",
                        column: x => x.MealPlanID,
                        principalTable: "MealPlans",
                        principalColumn: "MealPlanID",
                        onDelete: ReferentialAction.Cascade);
                });

            migrationBuilder.CreateIndex(
                name: "IX_CoachPreferredMealPlans_MealPlanID",
                table: "CoachPreferredMealPlans",
                column: "MealPlanID");
        }

        protected override void Down(MigrationBuilder migrationBuilder)
        {
            migrationBuilder.DropTable(
                name: "CoachPreferredMealPlans");

            migrationBuilder.CreateTable(
                name: "CoachMealPlan",
                columns: table => new
                {
                    PreferredByCoachesID = table.Column<Guid>(type: "uniqueidentifier", nullable: false),
                    PreferredMealPlansID = table.Column<Guid>(type: "uniqueidentifier", nullable: false)
                },
                constraints: table =>
                {
                    table.PrimaryKey("PK_CoachMealPlan", x => new { x.PreferredByCoachesID, x.PreferredMealPlansID });
                    table.ForeignKey(
                        name: "FK_CoachMealPlan_Coaches_PreferredByCoachesID",
                        column: x => x.PreferredByCoachesID,
                        principalTable: "Coaches",
                        principalColumn: "CoachID",
                        onDelete: ReferentialAction.Cascade);
                    table.ForeignKey(
                        name: "FK_CoachMealPlan_MealPlans_PreferredMealPlansID",
                        column: x => x.PreferredMealPlansID,
                        principalTable: "MealPlans",
                        principalColumn: "MealPlanID",
                        onDelete: ReferentialAction.Cascade);
                });

            migrationBuilder.CreateIndex(
                name: "IX_CoachMealPlan_PreferredMealPlansID",
                table: "CoachMealPlan",
                column: "PreferredMealPlansID");
        }
    }
}
