# PerfectFit
A cross-platform health, meal-planning and workout-tracking application built with an ASP.NET Core REST API, SQL Server, and .NET MAUI Client.

|Login|Dashboard|
|:---:|:---:|
| <picture><img alt="Login" src="assets/Screenshot_20261229_075521.png" width="240"></picture>| <picture><img alt="Dashboard" src="assets/Screenshot_20261229_083948.png" width="240"></picture> |

## Features
### Account and BMI Tracking
Register an account, sign in with JWT Authentication, update personal details or passwords, record height and weight measurements, and review BMI history over time.
|Register Account|Record BMI|BMI History|
|:---:|:---:|:---:|
| <picture><img alt="Register Account" src="assets/Screenshot_20261229_075433.png" width="240"></picture> | <picture><img alt="Record BMI" src="assets/Screenshot_20261229_075612.png" width="240"></picture>| <picture><img alt="BMI History" src="assets/Screenshot_20261229_083954.png" width="240"></picture> |

### Meal Plans and Daily Tracking
Browse 7-day meal plans, inspect daily meals and per-servings, check off meals eaten today with live calorie progress, and be able to rate selected plan.
|Meal Plans|Meal Plan Details|Meal Servings|Meals Today|
|:---:|:---:|:---:|:---:|
|<picture><img alt="Meal Plans" src="assets/Screenshot_20261229_075714.png" width="240"></picture>|<picture><img alt="Meal Plan Details" src="assets/Screenshot_20261229_075721.png" width="240"></picture>|<picture><img alt="Meal Servings" src="assets/Screenshot_20261229_075819.png" width="240"></picture>|<picture><img alt="Meals Today" src="assets/Screenshot_20261229_075838.png" width="240"></picture>|

### Coaches
Browse coaches, inspect each coach's stats, ratings, and recommended meal and workout plans, and be able to rate selected coach.

|Coaches|Coach Details|
|:---:|:---:|
|<picture><img alt="Coaches" src="assets/Screenshot_20261229_075858.png" width="240"></picture>|<picture><img alt="Coach Details" src="assets/Screenshot_20261229_080126.png" width="240"></picture>|

### Workout Plans & Guided Sessions
Unlock your coach's preferred workout plans, review each routine sequence, and run guided sessions.
|Workout Plans|Workout Plan Details|Workout Session|
|:---:|:---:|:---:|
| <picture><img alt="Workout Plans" src="assets/Screenshot_20261229_080311.png" width="240"></picture> | <picture><img alt="Workout Plan Details" src="assets/Screenshot_20261229_084025.png" width="240"></picture>| <picture><img alt="Workout Session" src="assets/Screenshot_20261229_080450.png" width="240"></picture> |

### Activity Log
Filter and review logged meals and workout sessions.

|Recent Activities|
|:---:|
| <picture><img alt="Recent Activities" src="assets/Screenshot_20261229_080514.png" width="240"></picture> |

## Getting Started
### Demo App
Download the Windows (`.zip`) or Android (`.apk`) build from [Releases](https://github.com/fgedemin/PerfectFit/releases) to try the app immediately without setting up the backend locally.

### Requirements
- [.NET 11 SDK](https://dotnet.microsoft.com/download) with the `maui` workload
- Microsoft SQL Server (local instance or remote)
- Android 7.0+ (API 24)
- Windows 10 `1809` (build `17763`) or later to run
  - built against Windows SDK `10.0.19041.0`

### Configuration
Update the SQL Server connection string and JWT signing keys in `PerfectFit.API/appsettings.json`:
```json
{
  "ConnectionStrings": {
    "PerfectFit": "Server=localhost;Database=PerfectFitDB;Trusted_Connection=True;TrustServerCertificate=True;"
  },
  "JwtSettings": {
    "accessToken": "<32+ character secret>",
    "refreshToken": "<32+ character secret>",
    "issuer": "https://localhost:5001",
    "audience": "PerfectFitUsers",
    "accessTokenExpirationInMinutes": "2880",
    "refreshTokenExpirationInMinutes": "20160"
  }
}
```
Set the API base address in `PerfectFit.Client/PerfectFit.Client.MAUI/Resources/Raw/appsettings.json`:
```json
{
  "ApiOptions": {
    "BaseUrl": "https://localhost:5001/"
  }
}
```
### Running the Application
1. Apply EF Core migrations and seed the catalog database:
```powershell
dotnet ef database update --project PerfectFit.Persistence --startup-project PerfectFit.API
sqlcmd -S localhost -d PerfectFitDB -E -C -b -i "PerfectFit.Persistence\Seeds\SeedCatalogData.sql"
```
2. Start the API:
```powershell
dotnet run --project PerfectFit.API
```
3. Launch the MAUI client on Windows (or deploy to an Android device):
```powershell
dotnet run --project PerfectFit.Client/PerfectFit.Client.MAUI -f net11.0-windows10.0.19041.0    # or whatever is installed
```
## Project Structure
- `PerfectFit.API`: ASP.NET Core Web API with JWT Authentication, refresh-token rotation, and endpoints for the main features
- `PerfectFit.Domain`: Core entities, value objects, enums, and domain validation rules
- `PerfectFit.Persistence`: EF Core `DbContext`, entity configurations, migrations, and SQL catalog seed data
- `PerfectFit.Client/PerfectFit.Client.Core`: Shared API clients, caching, serialization, and MVVM Architecture
- `PerfectFit.Client/PerfectFit.Client.MAUI`: Cross-platform Android and Windows interface built with .NET MAUI
- `assets/`: Application screenshots, database diagram, and legacy documentation

## Database Design
![entity relationship diagram](assets/ERD.png)

## Scopes and Limitations
### Scopes
- Users can register an account, sign in, edit personal details, change passwords and logout
- Users can record height and weight measurements, view their latest BMI, inspect full BMI history, and clear recorded entries
- Users can browse 7-day meal plans, view per-servings, check off meals eatan today, rate their selected plan and de-select it
- Users can browse coaches, review preferred meal and workout plans, select or de-select a coach, and submit ratings
- Users can run guided workout sessions with a live timer, step progress indicator, set tracking, and automatic session logging
- Users can review logged meal and activities filtered by date
### Limitations
- Workout plans only become available after a coach is selected on the account
- No offline mode support and requires internet connection to use the app
- Food, meal plan, workout, and coach catalogs are managed through SQL seed scripts
- Calorie intake is approximated from fixed servings, where users cannot log custom foods, edit portion sizes or track meals outside their selected plan
- Calories burned during workouts use fixed per-exercise estimates rather than adjusting for body weight, age, heart rate, or actual time spent per set
- Coaches are preset program catalogs rather than live trainers
- BMI, calorie intake, and calories burned are rough estimates for general reference only and are not medical or nutritional advice

## License
This repository is licensed under the [GED License v1.0 (Good Enough for Display)](LICENSE). Viewing and private non-commercial study are permitted; redistribution, public deployment, commercial use, and claiming this work as your own are not.

## Background
Originally developed in August 2021 as a specialization course project. The first version was built in ASP.NET Core (`.NET 5`) Web API, Entity Framework Core, SQL Server, and Xamarin.Forms client, and was later migrated to `.NET 11` and `.NET MAUI` while keeping the domain model, REST endpoints, and database schema.
- [Documentation (legacy)](assets/documentation-legacy.pdf): Original 2021 project documentation and architecture report
### Legacy UI (Xamarin.Forms)

|Dashboard|Meal Plans|
|:---:|:---:|
|<picture><img alt="Dashboard" src="assets/legacy-dashboard.png" width="240"></picture>|<picture><img alt="Meal Plans" src="assets/legacy-meal-plans.png" width="240"></picture>|

|Workouts|Coaches|
|:---:|:---:|
|<picture><img alt="Workouts" src="assets/legacy-workouts.png" width="240"></picture>|<picture><img alt="Coaches" src="assets/legacy-coaches.png" width="240"></picture>|
