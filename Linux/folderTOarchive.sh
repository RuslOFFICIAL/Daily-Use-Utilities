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
			folderTOarchive_Version) ;;
			*) continue ;;
		esac
		[[ "${value}" =~ ^[A-Za-z0-9._*?/[:space:]-]+$ ]] || continue
		printf -v "${key}" '%s' "${value}"
	done < "${VARIABLES_FILE}"
else
	echo "Warning: File not found at '${VARIABLES_FILE}'!" && echo -e "Check if there is that file or download it from the repository!\n"
fi

echo -e "folderTOarchive v${folderTOarchive_Version}\n"

# User Input
read -r -e -p "Enter the directory path to archive (e.g. /Path/To/Folder): " SourceDir
read -r -e -p "Enter the destination .TAR.GZ path (e.g. /Path/To/File.tar.gz): " ArchivePath

# Check and Clean.
if [ -z "${SourceDir}" ] || [ -z "${ArchivePath}" ]; then
	echo -e "No valid directory or output path was provided.\n"
	read -r -s -p "Press [Enter] to exit..."; exit 1
fi
SourceDir="${SourceDir/#\~/${HOME}}"
ArchivePath="${ArchivePath/#\~/${HOME}}"

if [ ! -d "${SourceDir}" ]; then
	echo -e "[ERROR] Source directory does not exist.\n"
	read -r -s -p "Press [Enter] to exit..."; exit 1
fi
SourceDir="$(cd "${SourceDir}" && pwd)"
if [[ "$(realpath -m "${ArchivePath}")" == "${SourceDir}"/* ]]; then
	echo -e "[ERROR] The archive can't be created inside the folder being archived.\n"
	read -r -s -p "Press [Enter] to exit..."; exit 1
fi
if [ -e "${ArchivePath}" ]; then
	read -r -p "'${ArchivePath}' exists. Overwrite? (y/N) " ow
	[[ "${ow}" =~ ^[Yy] ]] || { echo -e "\nCancelled.\n"; read -r -s -p "Press [Enter] to exit..."; exit 0; }
fi

# Compress to a temp file first, so a failure never destroys an existing archive.
echo "Compressing files..."
TmpFile="$(mktemp "${ArchivePath}.XXXXXX")" || exit 1
if tar -czf "${TmpFile}" -C "$(dirname "${SourceDir}")" -- "$(basename "${SourceDir}")" \
	&& mv -f "${TmpFile}" "${ArchivePath}"; then
	echo -e "\nSuccess! Created: ${ArchivePath}"
else
	rm -f "${TmpFile}"
	echo -e "\n[ERROR] An error occurred during compression."
fi

# End.
echo -e "\nDone!"
read -r -s -p "Press [Enter] to continue..."; exit 0
