#!/usr/bin/env bash

mkdir -p reports
grep -E '^[0-9-]+ [0-9:]+ ERROR ' \
	logs/database.log > reports/demo-errors.txt
grep -E " ERROR " \
	logs/database.log > reports/demo-errors02.txt
awk '$3 == "ERROR"' \
	logs/database.log > reports/demo-errors03.txt

