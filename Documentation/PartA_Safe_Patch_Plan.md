# Part A – Safe Patch Plan

## Application overview
- `Program.cs`: reads credentials, checks authentication, and shows the menu.
- `Auth.cs`: reads `users.txt` and checks username/password pairs.
- `Store.cs`: appends tickets to `tickets.csv` and displays saved tickets.

## Reproducing the bug
Sign in using the sample account described in the activity, add a ticket titled `Printer, 2nd floor`, then list the tickets. The displayed title and status are split incorrectly.

## Cause
`Store.Add()` writes comma-separated values by concatenating `who + "," + title + ",OPEN"`. `Store.ListAll()` then calls `line.Split(',')`. A comma inside the title is treated as a field separator. The status is read from `f[2]`, which is now part of the title.

## Smallest safe change
Use a CSV writer/parser that understands quoted fields, or quote and escape fields consistently when writing and use a proper CSV parser when reading. Do not rewrite authentication or unrelated storage behavior in this bug patch.

## Test plan
1. Failing case: `Printer, 2nd floor` must remain one title and show status `OPEN`.
2. Existing case: `Printer` must still display correctly.
3. Empty title: application must reject it or handle it consistently without corrupting the file.
4. Quote case: `Printer "A"` must be saved and displayed without losing quotation marks.

## Version and backup
Commit the original code before editing. Keep a copy of the original CSV file. After tests pass, commit the patch and increment the patch version (for example, 1.0.1).

## Publish and rollback
Publish the tested patch to the agreed location. If the new build causes a regression, stop distributing it and restore the previous known-good build and data backup. Do not overwrite user data during rollback.

## Monitoring
Review user reports and application errors after release. Confirm that new ticket titles and statuses remain correct.

## Separate risks to report
- `Program.cs`: hard-coded `admin/admin123` backdoor.
- `Auth.cs`: plaintext passwords.
- `Program.cs`: error message reveals whether a username exists.
- `Auth.cs` and `Store.cs`: hard-coded machine-specific paths.
- `Auth.cs`: malformed lines can cause an index error.
- `Store.cs`: no validation for null/empty or excessively long titles.
- All files: no application logging or visible version.

## Two-minute presentation script
Good day. The reported Helpdesk problem happens when a ticket title contains a comma. I reproduced it using the title “Printer, 2nd floor.” The cause is that the program writes comma-separated text by joining values with commas and reads it using Split(','). This incorrectly treats the comma in the title as a column separator. My smallest safe fix is to use correct CSV escaping and parsing, without changing the login system or other unrelated code. I will test the comma title, a normal title, an empty title, and a title containing quotation marks. Before the patch, I will commit and back up the original files. I will publish a new patch version and restore the previous stable version if the fix causes another issue. I will monitor reports after release. I will separately report the plaintext passwords, hard-coded administrator account, and fixed file paths because those are important risks but are outside this specific bug fix.
