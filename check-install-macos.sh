#!/usr/bin/env bash
#	Additional terms under GNU GPL section 7 apply: see LICENSE.md.
#
#	This program is free software: you can redistribute it and/or modify
#	it under the terms of the GNU General Public License as published by
#	the Free Software Foundation, either version 3 of the License, or
#	(at your option) any later version.
#
#	This program is distributed in the hope that it will be useful,
#	but WITHOUT ANY WARRANTY; without even the implied warranty of
#	MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE.  See the
#	GNU General Public License for more details.
#
#	You should have received a copy of the GNU General Public License
#	along with this program.  If not, see <http://www.gnu.org/licenses/>.
#
# Checks a Mac install of Zero Hour Reforged and says, in Uzbek, what is missing. It changes nothing.
#
#   ./check-install-macos.sh                          look in the places the game looks
#   ./check-install-macos.sh <zero-hour> [generals]   check these folders instead
#
# It looks where the game does (docs/configuration.md, "macOS and Linux install discovery"): InstallPath in
# Registry.ini, then ~/Games, macOS Steam and /Applications under the names PosixInstallRoot.cpp knows.
# Exit status is 0 when every check passes and 1 otherwise.

set -euo pipefail

APP_NAME="Zero Hour Reforged.app"
DATA_DIR="$HOME/Library/Application Support/Command and Conquer Generals Zero Hour Data"
REGISTRY="$DATA_DIR/Registry.ini"
ZERO_HOUR_NAMES=(
	"Command & Conquer Generals Zero Hour"
	"Command and Conquer Generals Zero Hour"
	"Command & Conquer Generals - Zero Hour"
	"Command & Conquer(tm) Generals Zero Hour"
	"Zero Hour"
)

failed=0
ok()   { printf '  ✓ %s\n' "$1"; }
bad()  { printf '  ✗ %s\n' "$1"; [ -n "${2:-}" ] && printf '      → %s\n' "$2"; failed=1; }
note() { printf '      %s\n' "$1"; }

# File names match in any case, as they do in the game.
holds() { [ -d "$1" ] && [ -n "$(find "$1" -maxdepth 1 -iname "$2" -print -quit 2>/dev/null)" ]; }

# "key = value" from Registry.ini; prints nothing when the key is absent or empty.
registry_value() {
	[ -f "$REGISTRY" ] || return 0
	awk -v key="$1" 'BEGIN { k = tolower(key) }
		{ line = $0; sub(/\r$/, "", line); i = index(line, "=")
		  if (i == 0) next
		  name = substr(line, 1, i - 1); gsub(/^[ \t]+|[ \t]+$/, "", name)
		  if (tolower(name) != k) next
		  value = substr(line, i + 1); gsub(/^[ \t]+|[ \t]+$/, "", value); print value; exit }' "$REGISTRY"
}

find_zero_hour() {
	local candidate name base
	candidate="$(registry_value "InstallPath")"
	if [ -n "$candidate" ] && holds "$candidate" "INIZH.big"; then printf '%s' "$candidate"; return; fi
	for base in "$HOME/Games" "$HOME/Library/Application Support/Steam/steamapps/common" "/Applications"; do
		for name in "${ZERO_HOUR_NAMES[@]}"; do
			if holds "$base/$name" "INIZH.big"; then printf '%s' "$base/$name"; return; fi
		done
	done
}

find_generals() {
	local zero_hour="$1" candidate
	for candidate in "$zero_hour" "$zero_hour/ZH_Generals" \
		"$zero_hour/../Command & Conquer Generals" "$zero_hour/../Command & Conquer(tm) Generals"; do
		if holds "$candidate" "Textures.big"; then (cd "$candidate" && pwd); return; fi
	done
	candidate="$(registry_value 'Generals\InstallPath')"
	if [ -n "$candidate" ] && holds "$candidate" "Textures.big"; then printf '%s' "$candidate"; fi
}

case "${1:-}" in
	-h|--help)
		echo "Foydalanish: ./check-install-macos.sh [zero-hour-papkasi] [generals-papkasi]"
		echo "Papka ko‘rsatilmasa, o‘yin qidiradigan joylar tekshiriladi."
		exit 0 ;;
esac

echo "Zero Hour Reforged o‘rnatilishini tekshirish"
echo

echo "1. Kompyuter"
if [ "$(uname -s)" = "Darwin" ]; then
	ok "macOS"
else
	bad "Bu macOS emas ($(uname -s))" "Bu skript faqat Mac uchun."
fi
if [ "$(uname -m)" = "arm64" ]; then
	ok "Apple M seriyasidagi chip (arm64)"
else
	bad "Chip: $(uname -m)" "Tayyor DMG faqat Apple M seriyasidagi Mac’da ishlaydi."
fi
if command -v sw_vers >/dev/null 2>&1; then
	version="$(sw_vers -productVersion)"
	if [ "${version%%.*}" -ge 13 ] 2>/dev/null; then
		ok "macOS $version"
	else
		bad "macOS $version" "macOS 13 yoki undan yangi tizim kerak."
	fi
fi

echo
echo "2. Ilova"
app=""
for folder in "$HOME/Applications" "/Applications"; do
	if [ -d "$folder/$APP_NAME" ]; then app="$folder/$APP_NAME"; break; fi
done
if [ -z "$app" ]; then
	bad "«Zero Hour Reforged» ilovasi topilmadi" \
		"DMG’ni oching va ilovani Applications ustiga sudrang (README.uz.md, «O‘rnatish va o‘ynash»)."
elif [ -x "$app/Contents/MacOS/generals" ]; then
	ok "Ilova: $app"
else
	bad "Ilova bor, lekin ichida dastur fayli yo‘q: $app" "Ilovani DMG’dan qayta nusxalang."
fi

echo
echo "3. Zero Hour fayllari (INIZH.big)"
zero_hour="${1:-}"
if [ -n "$zero_hour" ]; then
	zero_hour="${zero_hour%/}"
else
	zero_hour="$(find_zero_hour)"
fi
if [ -z "$zero_hour" ]; then
	bad "Zero Hour papkasi topilmadi" \
		"Papkani ~/Games/Zero Hour ga joylang yoki yo‘lini bering: ./check-install-macos.sh \"/yo‘l/Zero Hour\""
elif [ ! -d "$zero_hour" ]; then
	bad "Bunday papka yo‘q: $zero_hour" "Yo‘lni tekshiring. Finder’da INIZH.big faylini qidiring."
	zero_hour=""
elif holds "$zero_hour" "INIZH.big"; then
	ok "Zero Hour: $zero_hour"
else
	bad "Bu papkada INIZH.big yo‘q: $zero_hour" \
		"INIZH.big papkaning eng yuqori qavatida turishi kerak. RAR, setup.exe yoki data*.bin turgan papka mos emas."
	zero_hour=""
fi

echo
echo "4. Generals fayllari (Textures.big)"
generals="${2:-}"
if [ -n "$generals" ]; then
	generals="${generals%/}"
	if holds "$generals" "Textures.big"; then
		ok "Generals: $generals"
	else
		bad "Bu papkada Textures.big yo‘q: $generals" \
			"Asosiy Generals o‘yinining to‘liq papkasini ko‘rsating. TexturesZH.big boshqa fayl."
	fi
elif [ -z "$zero_hour" ]; then
	bad "Tekshirib bo‘lmadi: avval Zero Hour papkasi topilishi kerak"
else
	generals="$(find_generals "$zero_hour")"
	if [ -n "$generals" ]; then
		ok "Generals: $generals"
	else
		bad "Generals fayllari topilmadi" \
			"Asosiy Generals papkasini \"$zero_hour/ZH_Generals\" ichiga nusxalang. TexturesZH.big boshqa fayl."
	fi
fi

echo
if [ "$failed" -eq 0 ]; then
	echo "Hammasi joyida. O‘yinni Finder → Applications → Zero Hour Reforged orqali oching."
else
	echo "Kamchiliklar bor: yuqoridagi ✗ belgili qatorlarni tuzating va skriptni qayta ishga tushiring."
	note "Yordam: docs/macos-uz.md va docs/oyin-fayllari.md"
fi
exit "$failed"
