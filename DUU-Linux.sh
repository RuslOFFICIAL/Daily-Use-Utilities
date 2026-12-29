#!/usr/bin/env bash
[ -n "$BASH_VERSION" ] && set +H
cd "$(dirname "${0}")" || exit

# Define the file path.
FILE_PATH="./DUU-Launcher_Linux.sh"
DIRECTORY_NAME="Linux"

cd "$DIRECTORY_NAME" || { echo -e "Directory '$DIRECTORY_NAME' not found.\n"; read -r -s -p "Press [Enter] to continue..."; exit 1; }

if [ -f "$FILE_PATH" ]; then
	echo -e "Running file: '$(basename "$FILE_PATH")'...\n"
	bash "$FILE_PATH"
else
	echo "File not found: '$FILE_PATH'"
	read -r -s -p "Press [Enter] to continue..."; exit 1
fi
