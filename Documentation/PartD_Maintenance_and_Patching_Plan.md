# Part D – Software Maintenance and Patching Plan

**Application:** Student Records Management System  
**Technology:** C# Windows Forms, .NET 8, SQL Server LocalDB  
**Deployment method:** ClickOnce

## 1. Release history
| Version | Date | Changes |
|---|---|---|
| 1.0.0 | To be recorded on first release | Initial application build |
| 1.1.0 | Planned | Feature improvements and security enhancements |
| 1.1.1 | Planned | Small bug fixes |

Only versions actually built and published should be marked as released.

## 2. How users get updates
The application will be published through ClickOnce to the selected folder, network share, or web location. The update location and update-check behavior will be configured in the ClickOnce publishing settings. The publish version will be increased for each release.

## 3. Reporting a problem
Users should report the application version, the screen or feature involved, steps to reproduce the issue, expected behavior, actual behavior, and any displayed error message. They should not send passwords or sensitive student information in an issue report.

## 4. Priority
- Critical: suspected unauthorized access, data exposure, database corruption, or loss of student records. Stop affected use and investigate immediately.
- High: login unavailable or a major function is unusable. Begin investigation as soon as possible.
- Medium: report/export errors or a feature that has a workaround. Schedule a correction in the next suitable patch.
- Low: minor layout or usability issue. Include in planned maintenance.

## 5. Patch procedure
1. Record the report and application version.
2. Reproduce the issue using safe test data.
3. Identify the root cause.
4. Make the smallest reviewed change.
5. Run the failing test and regression tests.
6. Back up the source and relevant data.
7. Commit the change and update the version.
8. Publish a Release build through ClickOnce.
9. Test installation and update behavior.
10. Monitor logs and user feedback after release.

## 6. Rollback
If a release causes a serious regression, stop distributing that release. Publish or direct users to the previous known-good ClickOnce version where supported by the deployment configuration. Restore source code from the last stable Git commit. Restore database backups only when required and after assessing data loss risk. A code rollback must not casually overwrite newer student records.

## 7. Monitoring and logging
The application writes a log under `%AppData%\\ITELEC2StudentRecords\\application.log`. Each entry contains local date/time, level, application version, and a message. The log is used to investigate failures. Passwords and password hashes are never logged. Access to logs should be limited to authorized support personnel.

## 8. Known risks
- LocalDB is a per-machine dependency and must be installed and configured on the target computer.
- The database is local to the computer unless a shared SQL Server is configured.
- Users with access to the Windows account/database may have access to local student data; Windows and database permissions must be managed.
- ClickOnce signing and trusted-publisher behavior depend on the certificate and deployment environment.
- Database backup and restore procedures must be tested before production use.

## Conclusion
Regular maintenance, safe patching, backups, testing, and monitoring help keep the Student Records Management System reliable. Each release should be reviewed and tested before it is distributed.
