#!/usr/bin/env bash

set -o errexit -o nounset -o pipefail
IFS=$'\n\t'

if [[ "${SENDER:?}" == 'appearance_change' ]]; then
	sketchybar --reload
fi
