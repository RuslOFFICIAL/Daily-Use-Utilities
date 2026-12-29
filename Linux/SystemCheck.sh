#!/usr/bin/env bash
[ -n "${BASH_VERSION}" ] && set +H
cd "$(dirname "${0}")" || exit

# Admin check.
if [ "${EUID}" -ne 0 ]; then
	echo "Failure: This script must be run as an Administrator (sudo)."
	read -r -s -p "Press [Enter] to continue..."; exit 1
fi

# Variables.
VARIABLES_FILE_NAME="Variables.conf"
VARIABLES_FILE="../Configs/${VARIABLES_FILE_NAME}"

# Configs.
if [ -f "${VARIABLES_FILE}" ]; then
	while IFS='=' read -r key value || [[ -n "${key}" ]]; do
		value="${value%$'\r'}"
		case "${key}" in
			SystemCheck_Version) ;;
			*) continue ;;
		esac
		[[ "${value}" =~ ^[A-Za-z0-9._*?/[:space:]-]+$ ]] || continue
		printf -v "${key}" '%s' "${value}"
	done < "${VARIABLES_FILE}"
else
	echo "Warning: File not found at '${VARIABLES_FILE}'!" && echo -e "Check if there is that file or download it from the repository!\n"
fi

echo -e "SystemCheck v${SystemCheck_Version}\n"

# Confirmation.
while true; do
	read -r -e -p "Run this script? (Y/N) " confirmation
	case "${confirmation}" in
		[Yy]* ) echo; break ;;
		[Nn]* ) echo -e "\nOperation cancelled by user.\n"; read -r -s -p "Press [Enter] to continue..."; exit 0 ;;
		* ) echo -e "Please answer Y or n.\n" ;;
	esac
done

# Integrity Checks.
echo "Running system integrity checks..."

# Debian/Ubuntu systems.
if command -v apt &> /dev/null; then
	echo "Updating package lists..."
	apt update
	
	echo "Verifying installed packages (debsums)..."
	if command -v debsums &> /dev/null; then
		debsums -c 
	else
		echo "Please install 'debsums' to run integrity verification."
	fi

# Arch-based systems.
elif command -v pacman &> /dev/null; then
	echo "Checking package integrity..."
	pacman -Qkk
fi

# End.
echo -e "\nDone!"
read -r -s -p "Press [Enter] to continue..."; exit 0
