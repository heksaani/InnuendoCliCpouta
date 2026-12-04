#!/bin/bash
#
# Add users to the users table.
# Usage: icli-add-user.sh <users.csv>
# Line format: username;lastname;firstname;organization;email
# Requires: DBUSER, DBPASSWORD, DBHOST (see env.sh.example)

: "${DBUSER:?not set, run first: source env.sh}"
: "${DBPASSWORD:?not set, run first: source env.sh}"
: "${DBHOST:?not set, run first: source env.sh}"

while IFS= read -r line
do
  IFS=";" read -a array <<< "$line"
    if PGPASSWORD=$DBPASSWORD psql -U "$DBUSER" -h "$DBHOST" -d 'i2' -v ON_ERROR_STOP=1 -t -c "INSERT INTO users (username, lastname, firstname, organization, email) VALUES ('${array[0]}', '${array[1]}', '${array[2]}', '${array[3]}', '${array[4]}');"
  then
    echo "User ${array[0]} added."
  else
    >&2 echo "Failed to add user ${array[0]}."
  fi
done < "$1"
