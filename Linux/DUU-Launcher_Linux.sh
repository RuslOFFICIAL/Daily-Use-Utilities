#!/usr/bin/env bash
[ -n "${BASH_VERSION}" ] && set +H
cd "$(dirname "${0}")" || exit

# Variables.
VARIABLES_FILE_NAME="Variables.conf"
VARIABLES_FILE="../Configs/${VARIABLES_FILE_NAME}"
COMMANDS_FILE_NAME="DUU-Launcher_Info.conf"
COMMANDS_FILE="../Configs/${COMMANDS_FILE_NAME}"

# Configs.
if [ -f "${VARIABLES_FILE}" ]; then
	while IFS='=' read -r key value || [[ -n "${key}" ]]; do
		value="${value%$'\r'}"
		case "${key}" in
			DUU_Version) ;;
			*) continue ;;
		esac
		[[ "${value}" =~ ^[A-Za-z0-9._*?/[:space:]-]+$ ]] || continue
		printf -v "${key}" '%s' "${value}"
	done < "${VARIABLES_FILE}"
else
	echo "Warning: File not found at '${VARIABLES_FILE}'!" && echo -e "Check if there is that file or download it from the repository!\n"
fi

if [ ! -f "${COMMANDS_FILE}" ]; then
	echo "[ERROR]: File not found at '${COMMANDS_FILE}'!" && echo -e "Check if there is that file or follow the instruction in '${COMMANDS_FILE_NAME}.example'!\n"
	read -r -s -p "Press [Enter] to continue..."; exit 1
fi

while true; do
	echo -e "DUU-Launcher v${DUU_Version}\n"
	
	# Display options and build selection array.
	declare -A script_map
	options=()
	
	while IFS='|' read -r key label script || [[ -n "${key}" ]]; do
		script="${script%$'\r'}"
		
		# Skip comments or empty lines.
		[[ "${key}" =~ ^#.* ]] || [[ -z "${key}" ]] && continue
		
		echo "[${key}] ${label}"
		options+=("${key}")
		script_map["${key}"]="${script}"
	done < "${COMMANDS_FILE}"
	
	# Prompt for selection.
	if [ ${#options[@]} -eq 0 ]; then
		echo -e "[ERROR]: No options found in '${COMMANDS_FILE_NAME}'.\n"
		read -r -s -p "Press [Enter] to continue..."; exit 1
	fi
	
	echo
	while true; do
		read -r -e -p "Enter the choice ($(printf "%s, " "${options[@]}" | sed 's/, $//')): " user_choice
		
		if [[ -n "${user_choice}" && -n "${script_map[${user_choice}]+x}" ]]; then
			selected_script="${script_map[${user_choice}]}"
			break
		else
			echo "Invalid choice, please try again."
		fi
	done
	
	# Exit.
	if [[ "${selected_script}" == "Exit" || "${selected_script}" == "exit" ]]; then
		echo "Exiting..."
		exit 0
	fi
	
	# Execute the selected script.
	SCRIPT_DIR="${PWD}"
	TARGET_SCRIPT="${SCRIPT_DIR}/${selected_script}.sh"
	echo -e "Running \"${selected_script}\"...\n"
	
	if [ -f "${TARGET_SCRIPT}" ]; then
		if [[ "${selected_script}" != "CleanTemp" && "${selected_script}" != "SystemCheck" \
			&& "${EUID}" -eq 0 && -n "${SUDO_USER}" && "${SUDO_USER}" != "root" ]]; then
			sudo -u "${SUDO_USER}" -H bash "${TARGET_SCRIPT}"
		else
			bash "${TARGET_SCRIPT}"
		fi
	else
		echo "[ERROR]: Could not find script at ${TARGET_SCRIPT}"
	fi
	
	read -r -s -p $'\nPress [Enter] to return to the menu...'
	clear
done
