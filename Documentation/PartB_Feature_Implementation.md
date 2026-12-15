# Part B – Capstone Feature Implementation

## Project
Student Records Management System

## Implemented in source
1. **Multi-form:** `LoginForm` is shown with `ShowDialog()`. A successful login returns `DialogResult.OK`, and the signed-in username is passed to `MainForm` through its constructor. Closing the login window does not launch the main form.
2. **First account setup:** On an empty Users table, the user can create the first account. There is no hard-coded default username or password.
3. **File handling:** The last selected course is saved in the current Windows user's AppData folder using `Path.Combine` and `Directory.CreateDirectory`. File permission and I/O errors are caught.
4. **Basic report:** The Export CSV button exports student records with a header row. Fields are quoted and embedded quotes are doubled.
5. **Salted password hash:** A random 16-byte salt and PBKDF2-HMAC-SHA256 hash are stored. The implementation uses 600,000 iterations and a 32-byte hash. Login uses a parameterized query and fixed-time hash comparison.
6. **Secure coding:** SQL commands use parameters. The same generic login error is used for unknown users and incorrect passwords. No sample password is committed.
7. **Version and logging:** The main window displays `Application.ProductVersion`. Log entries include time, level, version, and message; passwords are not logged.
8. **Git:** Commit the completed source, database script, and documentation.

## Important setup note
Run `Database/StudentRecordsDB.sql` against the LocalDB instance before launching the application. The application also checks that its required tables exist. The connection string is in `Database.cs`; change it if your SQL Server instance differs.

## Limitations / production considerations
This is a classroom starter project, not a production student information system. It uses Windows Integrated Security and local LocalDB. A real deployment needs managed database access, tested backups, role-based authorization, privacy controls, and a properly trusted ClickOnce signing certificate.
