#!/bin/sh

set -e

VERSION=14-5-0
TARGET_DIR=build/${VERSION}/include

if [ ! -d "${TARGET_DIR}" ]; then
	echo "ERROR: Cannot clean target directory '"${TARGET_DIR}"' because it does not exist!"
	exit 1
fi

# Delete all files that arent .h or .hh
find "${TARGET_DIR}" -type f ! \( -name '*.h' -o -name '*.hh' \) -delete

# Delete empty directories recursively
find "${TARGET_DIR}" -type d -empty -delete

echo "SUCCESS: Finished target directory '"${TARGET_DIR}"' cleanup!"
