#!/bin/bash
# Fabrique une ou plusieurs recettes : ./faire.sh E0191_GrandeSalle_Mur_plein ...  -> glb/ et apercus/
ici=$(cd "$(dirname "$0")"&&pwd); R=$(dirname "$ici"); D=${ATELIER:-/opt}; W=${TMPDIR:-/tmp}/atelier; mkdir -p $R/glb $R/apercus $W
un(){ n=$1; r=${n%%_*}; w=$W/$n; rm -rf "$w"; mkdir -p "$w"; { $D/hote $ici/atelier.luau $R $n $w ${TAILLE:-1024} && python3 $ici/glb.py $w $R/glb/$r.glb && touch $w/ok && rm -f $w/*.rgba; } 2>&1; }
export -f un; export ici R D W TAILLE; printf '%s\n' "$@" | xargs -P 4 -I{} bash -c 'un {}'
a=(); for n in "$@"; do [ -f $W/$n/ok ] && a+=("$R/apercus/${n%%_*}.jpg" "$R/glb/${n%%_*}.glb" "$W/$n/infos.json"); done
[ ${#a[@]} -gt 0 ] && NODE_PATH=${NODE_PATH:-$(npm root -g)} node $ici/apercu.js "${a[@]}"
