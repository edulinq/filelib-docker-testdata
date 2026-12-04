#!/bin/bash

readonly BASE_DIR="/work"
readonly GIT_DIR="${BASE_DIR}/git"
readonly RAW_DIR="${BASE_DIR}/git-testdata"

function main() {
    if [[ $# -ne 0 ]]; then
        echo "USAGE: $0"
        return 1
    fi

    set -e
    trap exit SIGINT

    cd "${BASE_DIR}"

    git config --global init.defaultBranch main
    git config --global user.email "filelib@test.edulinq.org"
    git config --global user.name "FileLib"

    mkdir -p "${GIT_DIR}"

    for raw_path in "${RAW_DIR}"/* ; do
        cd "${BASE_DIR}"

        local name=$(basename "${raw_path}")
        local out_path="${GIT_DIR}/${name}.git"

        mkdir "${out_path}"
        cd "${out_path}"
        git init --bare

        cd /tmp
        rm -rf temp-repo
        git clone "${out_path}" temp-repo
        cd temp-repo
        cp -r "${raw_path}"/* .
        git add .
        git commit -m "Initial commit."
        git push "${out_path}"
    done

    chown -R lighttpd:lighttpd "${GIT_DIR}"

    return 0
}

[[ "${BASH_SOURCE[0]}" == "${0}" ]] && main "$@"
