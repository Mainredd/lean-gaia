#!/usr/bin/env bash
# Crea el espacio aislado de un investigador: un clon de una sola ref.
#
# Uso: crear_espacio.sh <rol> <destino> [--fase N] [--base TAG] [--url URL] [--verificador CLON_AUTOR]
#
#   rol      L1..L4 (fases 2 y 3), L5 (fase 4) o sintesis (fase 5)
#   destino  directorio nuevo (no tiene que existir, o tiene que estar vacío)
#   --fase   2 por defecto
#   --base   tag de partida; por defecto el cierre de la fase anterior:
#            fase 2 -> inv/<prog>-fase1-base, fase N -> inv/<prog>-fase(N-1)-congelada
#   --verificador  copia la rama entregada del clon local del autor, conservando su base
#   --url    repositorio de origen; por defecto $INV_REPO_URL o el de GitHub
#
# El clon:
#   - se hace con `git clone --single-branch --branch <tag> --no-tags`: sólo
#     contiene la historia del tag base, nunca ramas hermanas;
#   - trabaja en la rama local inv/<prog>/fase<N>-<rol>;
#   - queda con origin sin refspec de fetch y con el push desactivado
#     (url de push `no-push`): los investigadores no empujan;
#   - guarda en git config inv.programa, inv.fase, inv.rol, inv.base, inv.base-tag
#     (los usa verificar_investigacion.py);
#   - firma los commits como «inv <prog> <rol>» (no con la identidad de una persona).
#
# El programa se toma de $INV_PROGRAMA (por defecto prog-01).
set -euo pipefail

uso() { sed -n '2,13p' "$0" | sed 's/^# \{0,1\}//'; exit 2; }

[[ $# -ge 2 ]] || uso
ROL=$1; DESTINO=$2; shift 2
AUTOR=""; FASE=2; BASE=""; URL="${INV_REPO_URL:-https://github.com/Mainredd/lean-gaia.git}"
PROG="${INV_PROGRAMA:-prog-01}"
while [[ $# -gt 0 ]]; do
  case $1 in
    --fase) FASE=$2; shift 2 ;;
    --base) BASE=$2; shift 2 ;;
    --verificador) AUTOR=$2; shift 2 ;;
    --url)  URL=$2;  shift 2 ;;
    *) uso ;;
  esac
done

case "$FASE:$ROL" in
  2:L[1-4]|3:L[1-4]|4:L5|5:sintesis) ;;
  *) echo "error: el rol '$ROL' no trabaja en la fase $FASE" >&2; exit 2 ;;
esac

if [[ -z $BASE ]]; then
  if [[ $FASE == 2 ]]; then BASE="inv/$PROG-fase1-base"
  else BASE="inv/$PROG-fase$((FASE - 1))-congelada"; fi
fi
RAMA="inv/$PROG/fase$FASE-$ROL"

if [[ -e $DESTINO && -n "$(ls -A "$DESTINO" 2>/dev/null)" ]]; then
  echo "error: $DESTINO ya existe y no está vacío" >&2; exit 1
fi

if [[ -n $AUTOR ]]; then
  AUTOR=$(cd "$AUTOR" && pwd)
  BASE_SHA=$(git -C "$AUTOR" rev-parse --verify "refs/tags/${BASE}^{commit}")
  git clone --quiet --no-local --single-branch --no-tags --branch "$RAMA" "$AUTOR" "$DESTINO"
  git -C "$DESTINO" merge-base --is-ancestor "$BASE_SHA" HEAD
  git -C "$DESTINO" fetch --quiet --no-tags origin "refs/tags/$BASE:refs/tags/$BASE"
else
  git -c advice.detachedHead=false clone --quiet --no-local --single-branch --branch "$BASE" --no-tags "$URL" "$DESTINO"
  BASE_SHA=$(git -C "$DESTINO" rev-parse HEAD)
  git -C "$DESTINO" switch --quiet -c "$RAMA"
fi
cd "$DESTINO"

if [[ $ROL == sintesis ]]; then CARP=investigacion_explicativa/sintesis
else CARP=$(ls -d investigacion_explicativa/"$ROL"_* 2>/dev/null | head -n1 || true); fi
if [[ -z $CARP || ! -d $CARP ]]; then
  echo "error: el tag $BASE no tiene la carpeta del rol $ROL" >&2; exit 1
fi


# Sin refspec de fetch: `git fetch` no trae ramas; sin push.
git config --unset-all remote.origin.fetch || true
git remote set-url --push origin no-push
# Por si el clon trajo refs remotas, se borran (sólo quedan la rama y el tag base).
git for-each-ref --format='%(refname)' refs/remotes | while read -r r; do git update-ref --no-deref -d "$r"; done

git config inv.programa "$PROG"
git config inv.fase "$FASE"
git config inv.rol "$ROL"
git config inv.base "$BASE_SHA"
git config inv.base-tag "$BASE"
IDENTIDAD="$ROL"
if [[ -n $AUTOR ]]; then IDENTIDAD="verificador-$ROL"; fi
git config user.name "inv $PROG $IDENTIDAD"
git config user.email "inv-$PROG-$IDENTIDAD@localhost.invalid"

echo "Espacio creado: $(pwd)"
echo "  rama:   $RAMA"
echo "  base:   $BASE ($BASE_SHA)"
echo "  carpeta del rol: $CARP"
echo "  refs en el clon:"
git for-each-ref --format='    %(refname)'
echo "  push:   $(git remote get-url --push origin)"
echo "Lanzar al agente con el directorio de trabajo en $(pwd)/investigacion_explicativa"
