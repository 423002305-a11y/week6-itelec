# Part C – ClickOnce Deployment and Test Plan

## Publish procedure
1. Open `StudentRecordsApp.csproj` in Visual Studio 2022 with the .NET desktop development workload.
2. Restore NuGet packages and build the project.
3. Right-click the project and select Publish.
4. Create a Folder publishing profile and select ClickOnce if Visual Studio offers the ClickOnce target.
5. Choose a publish folder and installation/update location.
6. Set the publish version and update behavior.
7. Follow the instructor's signing requirement. A self-signed test certificate is not proof of publisher identity.
8. Select Release configuration and publish.
9. Keep the published output folder unchanged when copying it to the test computer.

## Test plan
| ID | Test | Expected result | Actual result |
|---|---|---|---|
| C01 | Install from publish folder on second Windows account/computer | Installer completes | To be tested |
| C02 | Launch app after database setup | Login screen opens | To be tested |
| C03 | Create first account | Salt and hash saved; no plaintext password | To be tested |
| C04 | Log in with correct credentials | Main form opens | To be tested |
| C05 | Log in with wrong username/password | Same generic error appears | To be tested |
| C06 | Add a student | Record appears in grid/database | To be tested |
| C07 | Update and delete a student | Selected record changes/is removed | To be tested |
| C08 | Export CSV and open in Excel | Header and columns display correctly | To be tested |
| C09 | Save course setting, close, reopen | Setting is available | To be tested |
| C10 | Trigger a handled error | Log entry is written | To be tested |
| C11 | Publish a visible change with higher version | Update behavior matches ClickOnce settings | To be tested |

## Important deployment dependency
The app uses SQL Server LocalDB. The target computer must have a compatible LocalDB installation and the `StudentRecordsDB` database created using the included SQL script. ClickOnce does not automatically install or migrate this database. For a self-contained classroom test, prepare the database on the test machine before launching the app.

## Record actual results
Do not mark any test as passed until it has been performed. Record the test date, Windows/Visual Studio version, outcome, and any issue found.
