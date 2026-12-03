#!/bin/sh
# Cache-bust: tag the staff board's script URLs with a hash of their contents so phones fetch fresh copies.
# Run after editing staff/analytics.js or rebuilding staff/payload.js.
cd "$(dirname "$0")/../staff" || exit 1
V=$(cat analytics.js payload.js | sha1sum | cut -c1-8)
sed -i -E "s#src=\"payload.js(\?v=[^\"]*)?\"#src=\"payload.js?v=$V\"#; s#src=\"analytics.js(\?v=[^\"]*)?\"#src=\"analytics.js?v=$V\"#" index.html
echo "stamped v=$V"
