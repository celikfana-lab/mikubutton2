#!/usr/bin/env bash
set -euo pipefail

package_dir="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)"

if kpackagetool6 -t Plasma/Applet -s miku-button >/dev/null 2>&1; then
    kpackagetool6 -t Plasma/Applet -u "$package_dir"
else
    kpackagetool6 -t Plasma/Applet -i "$package_dir"
fi
