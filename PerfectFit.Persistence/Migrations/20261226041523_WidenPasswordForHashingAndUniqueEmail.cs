using Microsoft.EntityFrameworkCore.Migrations;

#nullable disable

namespace PerfectFit.Persistence.Migrations;

/// <inheritdoc />
public partial class _20261226041523_WidenPasswordForHashingAndUniqueEmail : Migration
{
    /// <inheritdoc />
    protected override void Up(MigrationBuilder migrationBuilder)
    {
        migrationBuilder.AlterColumn<string>(
            name: "Password",
            table: "Accounts",
            type: "nvarchar(256)",
            maxLength: 256,
            nullable: false,
            oldClrType: typeof(string),
            oldType: "nvarchar(32)",
            oldMaxLength: 32);

        migrationBuilder.CreateIndex(
            name: "IX_Accounts_EmailAddress",
            table: "Accounts",
            column: "EmailAddress",
            unique: true);
    }

    /// <inheritdoc />
    protected override void Down(MigrationBuilder migrationBuilder)
    {
        migrationBuilder.DropIndex(
            name: "IX_Accounts_EmailAddress",
            table: "Accounts");

        migrationBuilder.AlterColumn<string>(
            name: "Password",
            table: "Accounts",
            type: "nvarchar(32)",
            maxLength: 32,
            nullable: false,
            oldClrType: typeof(string),
            oldType: "nvarchar(256)",
            oldMaxLength: 256);
    }
}
