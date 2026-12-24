#!/usr/bin/env bash
# Sign target/macos/Streaker.app with Developer ID, package it, then notarize and staple the .dmg.
# Run by the `sign-macos` job in .github/workflows/build.yml, which provides the variables below.
# Keep the same team and bundle id in every release: macOS ties what users allow the app to do to them.
set -euo pipefail

: "${APPLE_CERTIFICATE_P12:?}" "${APPLE_CERTIFICATE_PASSWORD:?}"
: "${APPLE_API_KEY_P8:?}" "${APPLE_API_KEY_ID:?}" "${APPLE_API_ISSUER_ID:?}"

app="target/macos/Streaker.app"
identity="Developer ID Application"
secrets="$(mktemp -d)"
keychain="$secrets/signing.keychain-db"
keychain_password="$(openssl rand -hex 32)"

# The ${list[@]+…} form below is for macOS's bash 3.2, where an empty array counts as unset.
search_list=()
while IFS= read -r line; do
    search_list+=("$(sed 's/^ *"//; s/"$//' <<<"$line")")
done < <(security list-keychains -d user)

cleanup() {
    security delete-keychain "$keychain" 2>/dev/null || true
    rm -rf "$secrets"
    security list-keychains -d user -s ${search_list[@]+"${search_list[@]}"} || true
}
trap cleanup EXIT

echo "Loading the certificate into a temporary keychain"
(umask 077 && base64 --decode <<<"$APPLE_CERTIFICATE_P12" > "$secrets/certificate.p12")
security create-keychain -p "$keychain_password" "$keychain"
security set-keychain-settings -lut 7200 "$keychain"
security unlock-keychain -p "$keychain_password" "$keychain"
security import "$secrets/certificate.p12" -k "$keychain" -f pkcs12 \
    -P "$APPLE_CERTIFICATE_PASSWORD" -T /usr/bin/codesign
rm "$secrets/certificate.p12"
# Lets codesign use the key without a prompt, which nobody could answer in CI.
security set-key-partition-list -S apple-tool:,apple: -s -k "$keychain_password" "$keychain" >/dev/null
security list-keychains -d user -s "$keychain" ${search_list[@]+"${search_list[@]}"}

echo "Signing the app"
# No entitlements: Streaker does nothing the hardened runtime blocks.
codesign --force --timestamp --options runtime \
    --keychain "$keychain" --sign "$identity" "$app"
codesign --verify --deep --strict --verbose=2 "$app"

dmg="$(scripts/build-dmg.sh "$app" target/dmg)"
codesign --force --timestamp --keychain "$keychain" --sign "$identity" "$dmg"

echo "Notarizing $dmg"
(umask 077 && printf '%s\n' "$APPLE_API_KEY_P8" > "$secrets/api-key.p8")
credentials=(--key "$secrets/api-key.p8" --key-id "$APPLE_API_KEY_ID" --issuer "$APPLE_API_ISSUER_ID")
# Go by the status notarytool reports: a rejected upload may still exit 0.
xcrun notarytool submit "$dmg" "${credentials[@]}" --wait --timeout 45m \
    --output-format json > "$secrets/result.json" || true
status="$(plutil -extract status raw "$secrets/result.json" 2>/dev/null || true)"
if [ "$status" != "Accepted" ]; then
    echo "Notarization failed"
    cat "$secrets/result.json"
    if id="$(plutil -extract id raw "$secrets/result.json" 2>/dev/null)"; then
        xcrun notarytool log "$id" "${credentials[@]}" || true
    fi
    exit 1
fi

xcrun stapler staple "$dmg"
xcrun stapler validate "$dmg"
spctl --assess --type open --context context:primary-signature --verbose=2 "$dmg"
