#!/usr/bin/env bash
[ -n "${BASH_VERSION}" ] && set +H
cd "$(dirname "${0}")" || exit

# Variables.
VARIABLES_FILE_NAME="Variables.conf"
VARIABLES_FILE="../Configs/${VARIABLES_FILE_NAME}"

# Configs.
if [ -f "${VARIABLES_FILE}" ]; then
	while IFS='=' read -r key value; do
		[[ "${key}" =~ ^#.* ]] || [[ -z "${key}" ]] && continue
		clean_value="${value%$'\r'}"
		export "${key}=${clean_value}"
	done < "${VARIABLES_FILE}"
else
	echo "Warning: File not found at '${VARIABLES_FILE}'!" && echo -e "Check if there is that file or download it from the repository!\n"
fi

echo "pngANDjpg ${pngANDjpg_Version}" && echo

# Menu Selection.
while true; do
	echo "1. PNG to JPG" && echo "2. JPG to PNG"
	read -r -e -p "Insert the choice (1, 2): " choice
	case "${choice}" in
		1) ext="png"; target="jpg"; break ;;
		2) ext="jpg"; target="png"; break ;;
		*) echo -e "Invalid choice, please try again.\n" ;;
	esac
done

# User Input.
echo
read -r -e -p "Enter source directory with images (e.g /Path/To/Input-Folder): " InputDir
read -r -e -p "Enter output directory for converted images (e.g. /Path/To/Output-Folder): " OutputDir

# Validate Directories
if [ -z "${InputDir}" ] || [ ! -d "${InputDir}" ]; then
	echo -e "Error: Invalid source directory.\n"
	read -r -s -p "Press [Enter] to exit..." && exit 1
fi

if [ ! -d "${OutputDir}" ]; then
	echo -n "Creating output directory..."
	mkdir -p "${OutputDir}"
	echo "Success!"
fi

# Convert.
echo -e "\nConverting .${ext} to .${target}..."
for f in "${InputDir}"/*."${ext}"; do
	[ -f "${f}" ] || continue
	
	export TARGET_FILE="${f}"
	export OUTPUT_DIR="${OutputDir}"
	export TARGET_EXT="${target}"

	filename=$(basename "${f}")
	base="${filename%.*}"
	echo "Converting \"${filename}\"..."
	
	python3 -c "import os; from PIL import Image; from pathlib import Path; \
	in_path = Path(os.environ['TARGET_FILE']); \
	out_dir = Path(os.environ['OUTPUT_DIR']); \
	im = Image.open(in_path); \
	im.convert('RGB').save(out_dir / f'{os.path.splitext(os.path.basename(os.environ[\"TARGET_FILE\"]))[0]}.{os.environ[\"TARGET_EXT\"]}')"
done

# End.
echo -e "\nDone!"
read -r -s -p "Press [Enter] to continue..." && exit 0
