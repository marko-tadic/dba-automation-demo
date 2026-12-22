# DBA Automation – DBAD26

En simulerad databasdriftmiljö för kursen Automation och skripting.
Alla data, loggar och konfigurationsvärden är fiktiva. Ingen databashanterare behövs.

## Startfiler
- `logs/demo.log`: demonstrationslogg för lärarens exempel.
- `logs/database.log`: loggfil för studentens praktiska arbete.
- `config/database.conf`: simulerad konfiguration.
- `data/`: fiktiva CSV-filer för backupövningar.

## Körinstruktioner
Komplettera denna del med instruktioner för dina egna skript och playbooks under kursen.
Kör kommandon från projektets rotkatalog om inget annat anges.

Publicera aldrig autentiseringsuppgifter, känslig information eller verkliga personuppgifter.

## Log analysis

Run from the project root:
```bash
scripts/analyze-log.sh
```
It will run the following:
```
mkdir -p reports
grep -E '^[0-9-]+ [0-9:]+ ERROR ' \
        logs/database.log > reports/demo-errors.txt
grep -E " ERROR " \
        logs/database.log > reports/demo-errors02.txt
awk '$3 == "ERROR"' \
        logs/database.log > reports/demo-errors03.txt
```
- First is using Regex. ^ to anchor the match to the start of the line, a date '([0-9-]+)', a timestamp '([0-9:+]), and the word ERROR in that exact order.
- Second one is just listing all standalone " ERROR " with whitespace added, so it ignores partial words like ('ERROR_CODE'). 
- Third one is using AWK to check if the third column is strictly equal to "ERROR" and ignore entries that merely mentions the word "ERROR" in their message body

The reports are saved in reports/
