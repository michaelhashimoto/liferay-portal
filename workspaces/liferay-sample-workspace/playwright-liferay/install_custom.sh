#!/usr/bin/env bash

set -o errexit
set -o nounset
set -o pipefail

cd "$(dirname "${BASH_SOURCE[0]}")"

function main {
	if [ -f ../playwright-custom/package.json ]
	then
		YARN_YARN_OFFLINE_MIRROR_PRUNING=false yarn --cwd ../playwright-custom install
	fi
}

main