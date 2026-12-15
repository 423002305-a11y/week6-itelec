ITELEC2 WEEK 6 – START HERE

PROJECT: Student Records Management System
TECH: C# Windows Forms, .NET 8, SQL Server LocalDB

SETUP:
1. Install Visual Studio 2022 and the ".NET desktop development" workload.
2. Install SQL Server Express LocalDB (if it is not already installed).
3. Open SQL Server Management Studio or Visual Studio SQL Server Object Explorer.
4. Connect to (localdb)\MSSQLLocalDB.
5. Run Database/StudentRecordsDB.sql.
6. Open StudentRecordsApp/StudentRecordsApp.csproj in Visual Studio.
7. Restore NuGet packages and build.
8. Run the application.
9. On the login screen, click "Create first account".
10. Create your own username and a password of at least 8 characters.
11. Log in and test student records, CSV export, and settings.

FILES:
- StudentRecordsApp/       Complete C# Windows Forms source
- Database/                SQL database setup script
- Documentation/           Parts A, B, C, D and test plan

IMPORTANT:
- No default account/password is included.
- Do not commit real student data or passwords to Git.
- The app uses LocalDB on the current computer. For another computer,
  install LocalDB and run the SQL script there before opening the app.
- ClickOnce publishing and second-computer testing still need to be
  performed in Visual Studio/Windows. They are not claimed as completed.
- If Visual Studio reports a NuGet or framework issue, check that the
  .NET 8 SDK and .NET desktop development workload are installed.
