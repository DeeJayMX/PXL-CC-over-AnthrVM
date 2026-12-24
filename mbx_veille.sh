#!/usr/bin/env bash
# mbx_veille.sh [boîte] — renvoi vers mbx-agent (24/12/2026). La veille du 22/08 sondait l'ancien relais. Une session branchée
# n'en a plus besoin : ses crochets lui donnent le courrier, et un mot d'Eliott la réveille. L'ancien script est dans l'historique.
A=$(ls -d /home/user/{PXL-MBX,pxl-mbx}/bin/mbx-agent.js 2> /dev/null | head -1)
[ -n "$A" ] || { echo "PXL-MBX n'est pas cloné ici : l'ajouter aux dépôts de la session (add_repo)." >&2; exit 1; }
exec node "$A" attendre ${1:+--as "$1"}
