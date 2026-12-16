#!/usr/bin/env bash

KLAIDA=0

# 15 °C – paskutinis vėsus laipsnis
GAUTA=$(./oras.sh 15)
if [[ "$GAUTA" == "Vėsu" ]]; then
  echo "✅ 15: $GAUTA"
else
  echo "❌ 15: laukta Vėsu, gauta $GAUTA"
  KLAIDA=$((KLAIDA + 1))
fi

# 16 °C – pirmas šiltas laipsnis
GAUTA=$(./oras.sh 16)
if [[ "$GAUTA" == "Šilta" ]]; then
  echo "✅ 16: $GAUTA"
else
  echo "❌ 16: laukta Šilta, gauta $GAUTA"
  KLAIDA=$((KLAIDA + 1))
fi

# Be argumento – laukiamas kodas 2
./oras.sh >/dev/null 2>&1
KODAS=$?
if ((KODAS == 2)); then
  echo "✅ be argumento: kodas $KODAS"
else
  echo "❌ be argumento: laukta 2, gauta $KODAS"
  KLAIDA=$((KLAIDA + 1))
fi

if ((KLAIDA > 0)); then
  echo "Ribų patikros nepavyko: $KLAIDA" >&2
  exit 1
fi

echo "Ribų patikros pavyko"
