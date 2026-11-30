#!/usr/bin/env bash
# Install Snowfront's Firefox chrome into one explicitly chosen profile.
set -euo pipefail

if [[ $# != 1 || ! -d $1 || ! -f $1/prefs.js ]]; then
  echo "Usage: bash setup-firefox.sh /path/to/firefox/profile" >&2
  echo "Find Profile Directory in Firefox's about:support page." >&2
  exit 2
fi
profile=${1%/}
source_css="$(cd "$(dirname "$0")/.." && pwd)/firefox/userChrome.css"
[[ -f $source_css ]] || { echo "Missing $source_css; run from a full repository checkout." >&2; exit 1; }
for file in "$profile/user.js" "$profile/chrome/userChrome.css"; do
  if [[ -e $file || -L $file ]]; then
    echo "Refusing to overwrite $file. Merge the Snowfront settings manually." >&2
    exit 1
  fi
done
mkdir -p "$profile/chrome"
cp "$source_css" "$profile/chrome/userChrome.css"
printf '%s\n' 'user_pref("toolkit.legacyUserProfileCustomizations.stylesheets", true);' > "$profile/user.js"
echo "Installed Snowfront Firefox styling. Restart Firefox to apply it."
echo "To undo, remove the installed userChrome.css and user.js and set toolkit.legacyUserProfileCustomizations.stylesheets to false in about:config."
