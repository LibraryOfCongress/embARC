#!/bin/bash

set -e # fail on any error

script_dir="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

if [ "${#}" -lt 3 ]; then
    echo "Usage: ${0} <app_name> <app_kind> <app_version> <path_to_app> [path_to_background]"
    echo "Exemple: ${0} /path/to/MyApp.app"
    exit 1
fi

app_name="${1}"
app_kind=${2}
app_version="${3}"
app_path="$(realpath "${4}")"
bg_path="$(realpath "${5}" 2>/dev/null || true)"

tmp_path="$(mktemp -d)"
trap "rm -rf ${tmp_path}" EXIT

tmp_files="tmp-${app_name}"

dmg="${app_name}_${app_kind}_${app_version}_Mac.dmg"

cp -R "${script_dir}/Skel/${app_kind}" "${tmp_path}/${tmp_files}"

if [[ -n "${bg_path}" ]]; then
    mkdir -p "${tmp_path}/${tmp_files}/.background"
    cp "${bg_path}" "${tmp_path}/${tmp_files}/.background/"
fi

cp -R "${app_path}" "${tmp_path}/${tmp_files}/"


if [[ "${app_path##*.}" = "app" ]] ; then
    ln -s /Applications "${tmp_path}/${tmp_files}/Applications"
fi

hdiutil create "${dmg}" -ov -fs HFS+ -format UDBZ -volname "${app_name}" -srcfolder "${tmp_path}/${tmp_files}"
