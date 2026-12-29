#!/usr/bin/env bash

cp config/database.conf config/database.conf.bak

sed -i 's/^backup_enabled=false/gbackup_enabled=true/' config/database.conf
