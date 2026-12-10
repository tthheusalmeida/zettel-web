#!/usr/bin/env bash
# Converte todas as gravações brutas (raw-*) nos clipes da landing. Rode da raiz do repositório.
cd "$(dirname "$0")"
E=../encode-clips.sh
for t in dark light; do
  for pair in leitura:leitura paleta:paleta mapa:mapa-mental livros:livros consumo:consumo buscar:buscar transcricao:transcricao backup:backup; do
    raw="${pair%%:*}"; name="${pair##*:}"
    sp=1; [ "$raw" = buscar ] && sp=1.3
    START=0.6 SPEED=$sp bash $E raw-$raw-$t.mp4 $name $t > /dev/null || echo "FALHOU $name $t"
  done
done
# o clipe "visual" troca o tema dentro dele: grava-se só em dark e serve para os dois
for t in dark light; do START=0.6 bash $E raw-visual-dark.mp4 visual $t > /dev/null || echo "FALHOU visual $t"; done
echo FIM
