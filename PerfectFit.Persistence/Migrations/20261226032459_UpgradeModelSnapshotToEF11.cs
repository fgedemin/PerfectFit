using Microsoft.EntityFrameworkCore.Migrations;

#nullable disable

namespace PerfectFit.Persistence.Migrations;

/// <inheritdoc />
public partial class _20261226032459_UpgradeModelSnapshotToEF11 : Migration
{
    /// <inheritdoc />
    protected override void Up(MigrationBuilder migrationBuilder)
    {
        migrationBuilder.AlterColumn<string>(
            name: "RatingType",
            table: "Ratings",
            type: "nvarchar(8)",
            maxLength: 8,
            nullable: false,
            oldClrType: typeof(string),
            oldType: "nvarchar(max)");
    }

    /// <inheritdoc />
    protected override void Down(MigrationBuilder migrationBuilder)
    {
        migrationBuilder.AlterColumn<string>(
            name: "RatingType",
            table: "Ratings",
            type: "nvarchar(max)",
            nullable: false,
            oldClrType: typeof(string),
            oldType: "nvarchar(8)",
            oldMaxLength: 8);
    }
}
