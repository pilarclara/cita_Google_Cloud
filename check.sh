#!/bin/bash

RESPONSE=$(curl -s "https://sige.gva.es/qsige.localizador/citaPrevia/disponible/centro/85/servicio/290/calendario")

if echo "$RESPONSE" | grep -q '"estado":[[:space:]]*0'; then
  curl -s -X POST "https://api.telegram.org/bot$BOT_TOKEN/sendMessage" \
    -d "chat_id=$CHAT_ID" \
    -d "text=⚠️ *¡CITA DISPONIBLE!*" \
    -d "parse_mode=Markdown"
else
  echo "No hay citas disponibles"
fi
