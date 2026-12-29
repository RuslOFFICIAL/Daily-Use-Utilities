#!/usr/bin/env bash
[ -n "${BASH_VERSION}" ] && set +H
cd "$(dirname "${0}")" || exit

# Variables.
VARIABLES_FILE_NAME="Variables.conf"
VARIABLES_FILE="../Configs/${VARIABLES_FILE_NAME}"
INCLUDE_FILE_1_NAME="DUU-Launcher_Info.conf"
INCLUDE_FILE_1="../Configs/${INCLUDE_FILE_1_NAME}"

# Configs.
if [ -f "${VARIABLES_FILE}" ]; then
	while IFS='=' read -r key value || [[ -n "${key}" ]]; do
		value="${value%$'\r'}"
		case "${key}" in
			DUU_Version|Executable) ;;
			*) continue ;;
		esac
		[[ "${value}" =~ ^[A-Za-z0-9._*?/[:space:]-]+$ ]] || continue
		printf -v "${key}" '%s' "${value}"
	done < "${VARIABLES_FILE}"
else
	echo "Warning: File not found at '${VARIABLES_FILE}'!" && echo -e "Check if there is that file or download it from the repository!\n"
fi

echo -e "Linux-TARGZ ${DUU_Version}\n"

# Paths
SOURCE_DIR=".."
STAGING_DIR="${SOURCE_DIR}/TempReleaseLinux"
CONFIGS_DIR="${STAGING_DIR}/Configs"
ZIP_FOLDER="${SOURCE_DIR}/Releases"
ZIP_FILE="${ZIP_FOLDER}/DUU_${DUU_Version}-Linux.tar.gz"

echo -n "Cleaning release folder... "
rm -f "${ZIP_FOLDER}"/DUU_*-Linux.tar.gz

echo "Done!" && echo -n "Preparing release folder... "
rm -rf "${STAGING_DIR}"
mkdir -p "${STAGING_DIR}"

echo "Done!" && echo -n "Copying files... "
shopt -s dotglob
for item in ../*; do
	name=$(basename "${item}")
	
	if [[ "${name}" == "TempReleaseLinux" || "${name}" == "TempReleaseWin" || "${name}" == "Releases" || "${name}" == ".git" || "${name}" == "Configs" || "${name}" == "Windows" || "${name}" == *.lnk || "${name}" == DUU-Windows.bat ]]; then
		continue
	fi

	cp -a "${item}" "${STAGING_DIR}/"
done
shopt -u dotglob

echo "Done!" && echo -n "Including '.example' and config files in release... "
mkdir -p "${CONFIGS_DIR}"
cp ../Configs/*.example "${CONFIGS_DIR}/"
cp "${VARIABLES_FILE}" "${CONFIGS_DIR}"
cp "${INCLUDE_FILE_1}" "${CONFIGS_DIR}"

# Make files to be executable.
if [ -n "${Executable}" ]; then
	echo "Done!" && echo -n "Applying executable permissions... "
	
	(cd "${STAGING_DIR}" && chmod +x ${Executable} 2>/dev/null)
fi

echo "Done!" && echo -n "Compressing into .tar.gz file... "
mkdir -p "${ZIP_FOLDER}"
tar -czf "${ZIP_FILE}" -C "${STAGING_DIR}" .

echo "Done!" && echo -n "Cleaning up temporary folders... "
rm -rf "${STAGING_DIR}"

echo "Done!" && echo -e "\nDone!"
echo "The release is ready inside the 'Releases' folder."
read -r -s -p "Press [Enter] to continue..."; exit 0
