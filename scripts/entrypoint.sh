#!/bin/bash
set -eu
# Keep the familiar vol command while enforcing an offline symbol/cache configuration.
# The actual executable is the tested Volatility 3 installation in the frozen image.
WC_NATIVE_VOL=$(command -v vol) || { echo "Volatility 3 executable 'vol' missing"; exit 1; }
export WC_NATIVE_VOL
wc_bin=$(mktemp -d)
cat > "$wc_bin/vol" <<'WRAPPER'
#!/bin/bash
set -eu
# Only the instructor's temporary symbol-prep override enables online discovery.
if [[ "${WC_SYMBOL_PREP:-0}" == 1 ]]; then
    exec "$WC_NATIVE_VOL" -s /symbols --cache-path /volcache "$@"
fi
exec "$WC_NATIVE_VOL" --offline -s /symbols --cache-path /volcache "$@"
WRAPPER
chmod 700 "$wc_bin/vol"
export PATH="$wc_bin:$PATH"
if [ "$#" -eq 0 ]; then
    exec /bin/bash -i
fi
exec /bin/bash "$@"
