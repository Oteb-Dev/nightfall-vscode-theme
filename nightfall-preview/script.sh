#!/usr/bin/env bash
# Expansões, arrays, traps, here-docs, redirecionamentos e controle de fluxo.
set -Eeuo pipefail
shopt -s extglob nullglob

readonly THEME_NAME="Nightfall"

declare -A COLORS=(
    [background]="#11131B"
    [foreground]="#F8F8F2"
    [accent]="#7DD3FC"
)

files=(./*.ts ./config.*)

cleanup() {
    local exit_code=$?

    printf 'Finalizando com código %d\n' "$exit_code" >&2
}

trap cleanup EXIT

describe_color() {
    local key=$1
    local value=${COLORS[$key]:-"indefinida"}

    printf '%-12s %s\n' "$key" "$value"
}

for key in "${!COLORS[@]}"; do
    describe_color "$key"
done

if [[ ${#files[@]} -gt 0 ]]; then
    printf 'Amostras encontradas: %d\n' "${#files[@]}"
else
    printf 'Nenhuma amostra encontrada\n'
fi

case "$THEME_NAME" in
    Nightfall|Custom) echo "Tema suportado: $THEME_NAME" ;;
    *) printf 'Tema desconhecido: %s\n' "$THEME_NAME" >&2; exit 2 ;;
esac

read -r -d '' json_payload <<'JSON' || true
{
    "theme": "Nightfall",
    "enabled": true
}
JSON

printf '%s\n' "${json_payload//Nightfall/$THEME_NAME}"
printf 'Shell: %s\n' "$BASH_VERSION"
