setlocal EnableDelayedExpansion

:: Link the shared libojph from the host environment, found through its
:: ojph.pc, instead of building the fork of OpenJPH from source.
set "OJPH_SYSTEM_LIBOJPH=1"
set "PKG_CONFIG_PATH=%LIBRARY_PREFIX%\lib\pkgconfig"
:: The source is the tag's archive, not an sdist: give the package its version, which
:: it would otherwise ask git for.
echo version = "%PKG_VERSION%"> ojph\_static_version.py
if errorlevel 1 exit 1
python -m pip install . -vv --no-deps --no-build-isolation
if errorlevel 1 exit 1
