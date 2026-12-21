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

echo -e "docxANDpdf ${docxANDpdf_Version}\n"

# Menu Choice.
while true; do
	echo "1. DOCX to PDF" && echo "2. PDF to DOCX"
	read -r -e -p "Insert the choice (1, 2): " choicev
	[[ "${choicev}" == "1" || "${choicev}" == "2" ]] && break
	echo -e "Invalid choice, please try again.\n"
done

# User Input.
echo
read -r -e -p "Enter the source directory with input files (e.g. /Path/To/Input-Folder): " InputDir
read -r -e -p "Enter the output directory for output files (e.g. /Path/To/Output-Folder): " OutputDir
InputDir="${InputDir/#\~/${HOME}}"
OutputDir="${OutputDir/#\~/${HOME}}"

# Validate and Prepare Directories.
if [ -z "${InputDir}" ] || [ ! -d "${InputDir}" ]; then
	echo -e "Error: Source directory does not exist.\n"
	read -r -s -p "Press [Enter] to exit..." && exit 1
fi

if [ ! -d "${OutputDir}" ]; then
	echo "Creating output directory..."
	mkdir -p "${OutputDir}"
fi

# Logic for Conversion.
shopt -s nullglob nocaseglob
if [ "${choicev}" == "1" ]; then
	# DOCX to PDF (LibreOffice; docx2pdf needs MS Word).
	SOFFICE="$(command -v soffice || command -v libreoffice)"
	if [ -z "${SOFFICE}" ]; then
		echo -e "Error: LibreOffice not found (e.g. 'sudo apt install libreoffice-writer').\n"
		read -r -s -p "Press [Enter] to exit..." && exit 1
	fi
	for f in "${InputDir}"/*.docx; do
		echo "Processing: $(basename "${f}")"
		"${SOFFICE}" --headless --convert-to pdf --outdir "${OutputDir}" "${f}" >/dev/null 2>&1 \
			|| echo "[ERROR] Failed: $(basename "${f}")"
	done
else
	# PDF to DOCX.
	if ! python3 -c "import pdf2docx" &> /dev/null; then
		echo "'pdf2docx' not found. Installing..."
		if pip3 install pdf2docx || pip3 install --break-system-packages pdf2docx; then
			echo "Success!"
		else
			echo -e "[ERROR] Install failed (try a venv or pipx).\n"
			read -r -s -p "Press [Enter] to exit..." && exit 1
		fi
	fi
	for f in "${InputDir}"/*.pdf; do
		echo "Processing: $(basename "${f}")"
		python3 -c "import sys; from pdf2docx import Converter; cv = Converter(sys.argv[1]); cv.convert(sys.argv[2]); cv.close()" \
			"${f}" "${OutputDir}/$(basename "${f%.*}").docx"
	done
fi

# End.
echo -e "\nDone!"
read -r -s -p "Press [Enter] to continue..." && exit 0
