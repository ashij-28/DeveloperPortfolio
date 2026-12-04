# Q2: Shell Scripting and Automation

All scripts start with a shebang line and an author comment, and are executable (`chmod +x`).

## sysinfo.sh
Prints a formatted report: name, roll number and date; CPU model and cores; total and used memory (`free -h` + `awk`); top 3 processes by CPU (`ps`, `sort`, `head`); and the footer `Report generated successfully.`

```bash
./ShellScripts/sysinfo.sh > ShellScripts/sysinfo_output.txt
```

## backup.sh
Creates `~/DeveloperPortfolio_Backups/backup_YYYY-MM-DD_HH-MM-SS.tar.gz`, prints the filename and size, and appends a line to `backup.log`. It prints `Usage: ./backup.sh <folder>` if no argument is given and an error if the folder does not exist.

```bash
./ShellScripts/backup.sh ~/DeveloperPortfolio
```

## calculator.sh
Extra practice script showing variables, arithmetic expansion and `case` statements (a = 20, b = 10).
