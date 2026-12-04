#!/bin/sh
set -eu

script="$(dirname "$0")/dowork.sh"

output=$(
    { sed '/^# Remove old generated data/,$d' "$script"
      cat <<'EOF'
curl() { return 0; }
upload -T first destination
upload -T second destination
EOF
    } | sh
)
printf '%s\n' "$output" | grep -Fx 'FTP uploads: 2/2 succeeded (100%); 0 failed.'

output=$(
    { sed '/^# Remove old generated data/,$d' "$script"
      sed -n '/^upload_docs() {/,/^}/p' "$script"
      cat <<'EOF'
curl() { if [ "$2" = bad ]; then return 9; fi; }
docs_url=destination
upload -T first destination
upload_docs bad || exit 1
echo 'unexpected continuation'
EOF
    } | sh 2>&1
) && { echo 'Expected documentation upload failure' >&2; exit 1; }
printf '%s\n' "$output" | grep -F 'Documentation upload failed'
printf '%s\n' "$output" | grep -Fx 'FTP uploads: 1/2 succeeded (50%); 1 failed.'
printf '%s\n' "$output" | grep -Fx 'Script exited with status 1; not all uploads may have been attempted.'
if printf '%s\n' "$output" | grep -F 'unexpected continuation'; then
    exit 1
fi

output=$(
    { sed '/^# Remove old generated data/,$d' "$script"
      echo 'exit 1'
    } | sh
) && { echo 'Expected early failure' >&2; exit 1; }
printf '%s\n' "$output" | grep -Fx 'FTP uploads: none attempted (success rate unavailable).'
