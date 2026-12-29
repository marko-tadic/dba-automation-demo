#!/usr/bin/env bash

config="${1:-config/database.conf}"
value="${2:-true}"

if [[ "$value" != "true" && "$value" != "false" ]]; then
	echo "Invalid value: $value (must be true or false)" >&2
	exit 1
fi

if [[ ! -f "$config" || ! -r "$config" || ! -w "$config" ]]; then
	echo "Cannot read or write config: $config" >&2
	exit
fi

count=$(grep -c 'backup_enabled=' "$config")
if [[ "$count" -ne 1 ]]; then
	echo "Expected exactly 1 backup_enabled key in $config, found $count" >&2
	exit 1
fi

if grep -Fxq "backup_enabled=$value" "$config"; then
	echo "No changes needed: backup_enabled is already $value"
	exit 0
fi

tmp_file=$(mktemp) || exit 1

if sed "s/^backup_enabled=.*/backup_enabled=$value/" "$config" > "$tmp_file"; then
	if ! cmp -s "$config" "$tmp_file"; then
		cp "$config" "$config.bak" || { rm -f "$tmp_file"; exit 1; }
		mv "$tmp_file" "$config" || exit 1
		echo "Updated backup_enabled=$value in $config"
	else
		rm -f "$tmp_file"
		echo "No changes made."
	fi
else
	rm -f "$tmp_file"
	echo "Failed to process $config" >&2
	exit 1
fi


