#!/usr/bin/env bash
# mbx_dire.sh <texte|-> [boîte] — renvoi vers mbx-agent (24/12/2026). La version du 22/08 parlait au relais de pxl-tx, qui a
# arrêté MBX le 31/10 : MBX est le service pxl-mbx du VPS, dépôt PXL-MBX. L'ancien script est dans l'historique git.
A=$(ls -d /home/user/{PXL-MBX,pxl-mbx}/bin/mbx-agent.js 2> /dev/null | head -1)
[ -n "$A" ] || { echo "PXL-MBX n'est pas cloné ici : l'ajouter aux dépôts de la session (add_repo)." >&2; exit 1; }
[ -n "${1:-}" ] || { echo "usage : mbx_dire.sh <texte|-> [boîte]" >&2; exit 2; }
exec node "$A" envoyer ${MBX_AS:+--as "$MBX_AS"} "${2:-all}" "$1"
