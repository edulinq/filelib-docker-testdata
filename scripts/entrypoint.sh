#!/bin/bash

readonly BASE_DIR="/work"
readonly CONFIG_DIR="${BASE_DIR}/config"

function main() {
    if [[ $# -ne 0 ]]; then
        echo "USAGE: $0"
        return 1
    fi

    set -e
    trap exit SIGINT

    cd "${BASE_DIR}"

    /usr/sbin/sshd

    lighttpd -tt -f "${CONFIG_DIR}/lighttpd-http.conf"
    lighttpd -D -f "${CONFIG_DIR}/lighttpd-http.conf"

    return 0
}

[[ "${BASH_SOURCE[0]}" == "${0}" ]] && main "$@"
