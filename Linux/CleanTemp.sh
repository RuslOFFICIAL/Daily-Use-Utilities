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
			CleanTemp_Version) ;;
			*) continue ;;
		esac
		[[ "${value}" =~ ^[A-Za-z0-9._*?/[:space:]-]+$ ]] || continue
		printf -v "${key}" '%s' "${value}"
	done < "${VARIABLES_FILE}"
else
	echo "Warning: File not found at '${VARIABLES_FILE}'!" && echo -e "Check if there is that file or download it from the repository!\n"
fi

echo "CleanTemp v${CleanTemp_Version}" && echo

# Confirmation.
while true; do
	read -r -e -p "Run this script? (Y/N) " confirmation
	case "${confirmation}" in
		[Yy]* ) echo; break ;;
		[Nn]* ) echo -e "\nOperation cancelled by user.\n"; read -r -s -p "Press [Enter] to continue..."; exit 0 ;;
		* ) echo -e "Please answer Y or n.\n" ;;
	esac
done

# Deletion.
TEMP_DIR="/tmp"
echo -e "Deleting the contents of the folder \"${TEMP_DIR}\"...\n"

# Scan initial stats before deletion.
initial_bytes=0
initial_files=0
initial_dirs=0
if [ -d "${TEMP_DIR}" ]; then
	initial_bytes=$(du -sb "${TEMP_DIR}" 2>/dev/null | awk '{print $1}')
	[ -z "${initial_bytes}" ] && initial_bytes=$(( $(du -sk "${TEMP_DIR}" 2>/dev/null | awk '{print $1}') * 1024 ))
	initial_files=$(find "${TEMP_DIR}" -mindepth 1 -type f 2>/dev/null | wc -l)
	initial_dirs=$(find "${TEMP_DIR}" -mindepth 1 -type d 2>/dev/null | wc -l)
fi

# Delete files and directories.
find "${TEMP_DIR}" -mindepth 1 -xdev \
	! -path '/tmp/.X11-unix*' ! -path '/tmp/.ICE-unix*' ! -path '/tmp/.font-unix*' \
	! -path '/tmp/.XIM-unix*' ! -path '/tmp/systemd-private-*' ! -path '/tmp/ssh-*' \
	! -path '/tmp/tmux-*' -delete 2>/dev/null

# Scan remaining stats after deletion.
remain_bytes=0
remain_files=0
remain_dirs=0
if [ -d "${TEMP_DIR}" ]; then
	remain_bytes=$(du -sb "${TEMP_DIR}" 2>/dev/null | awk '{print $1}')
	[ -z "${remain_bytes}" ] && remain_bytes=$(( $(du -sk "${TEMP_DIR}" 2>/dev/null | awk '{print $1}') * 1024 ))
	remain_files=$(find "${TEMP_DIR}" -mindepth 1 -type f 2>/dev/null | wc -l)
	remain_dirs=$(find "${TEMP_DIR}" -mindepth 1 -type d 2>/dev/null | wc -l)
fi

# Calculate actual deleted totals safely.
file_count=$((initial_files - remain_files))
[ "${file_count}" -lt 0 ] && file_count=0

dir_count=$((initial_dirs - remain_dirs))
[ "${dir_count}" -lt 0 ] && dir_count=0

freed_bytes=$((initial_bytes - remain_bytes))
[ "${freed_bytes}" -lt 0 ] && freed_bytes=0
freed_mb=$(awk -v bytes="${freed_bytes}" 'BEGIN {printf "%.2f", bytes / 1024 / 1024}')

# End.
echo -e "\nDone!"
echo "Files deleted:	${file_count}"
echo "Directories removed:	${dir_count}"
echo "Space freed:	${freed_mb} MB"
read -r -s -p "Press [Enter] to continue..."; exit 0
