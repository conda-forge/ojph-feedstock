#!/bin/bash
set -exuo pipefail

# Link the shared libojph from the host environment, found through its
# ojph.pc, instead of building the fork of OpenJPH from source.
export OJPH_SYSTEM_LIBOJPH=1
export PKG_CONFIG_PATH="${PREFIX}/lib/pkgconfig"
# The source is the tag's archive, not an sdist: give the package its version, which
# it would otherwise ask git for.
printf 'version = "%s"\n' "${PKG_VERSION}" > ojph/_static_version.py
python -m pip install . -vv --no-deps --no-build-isolation
