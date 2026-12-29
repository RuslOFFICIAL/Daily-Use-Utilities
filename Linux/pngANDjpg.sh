#!/usr/bin/env bash
[ -n "${BASH_VERSION}" ] && set +H
cd "$(dirname "${0}")" || exit

# Variables.
VARIABLES_FILE_NAME="Variables.conf"
VARIABLES_FILE="../Configs/${VARIABLES_FILE_NAME}"

# Configs.
if [ -f "${VARIABLES_FILE}" ]; then
	while IFS='=' read -r key value || [[ -n "${key}" ]]; do
		value="${value%$'\r'}"
		case "${key}" in
			pngANDjpg_Version) ;;
			*) continue ;;
		esac
		[[ "${value}" =~ ^[A-Za-z0-9._*?/[:space:]-]+$ ]] || continue
		printf -v "${key}" '%s' "${value}"
	done < "${VARIABLES_FILE}"
else
	echo "Warning: File not found at '${VARIABLES_FILE}'!" && echo -e "Check if there is that file or download it from the repository!\n"
fi

echo "pngANDjpg v${pngANDjpg_Version}" && echo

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
InputDir="${InputDir/#\~/${HOME}}"
OutputDir="${OutputDir/#\~/${HOME}}"

# Validate Directories
if [ -z "${InputDir}" ] || [ ! -d "${InputDir}" ]; then
	echo -e "Error: Invalid source directory.\n"
	read -r -s -p "Press [Enter] to exit..."; exit 1
fi

if [ ! -d "${OutputDir}" ]; then
	echo -n "Creating output directory..."
	mkdir -p "${OutputDir}"
	echo "Success!"
fi

# Convert.
python3 -c "import PIL" 2>/dev/null || { echo "[ERROR] 'Pillow' is missing. Install it in a 'venv', then run again."; exit 1; }
shopt -s nullglob nocaseglob
echo -e "\nConverting .${ext} to .${target}..."
for f in "${InputDir}"/*."${ext}"; do
	filename=$(basename "${f}")
	base="${filename%.*}"
	echo "Converting \"${filename}\"..."
python3 - "${f}" "${OutputDir}/${base}.${target}" <<'PY'
import sys
from PIL import Image
src, dst = sys.argv[1], sys.argv[2]
with Image.open(src) as im:
    im = im.convert("RGBA")
    bg = Image.new("RGBA", im.size, (255, 255, 255, 255))
    bg.alpha_composite(im)
    bg.convert("RGB").save(dst)
PY
done

# End.
echo -e "\nDone!"
read -r -s -p "Press [Enter] to continue..."; exit 0
