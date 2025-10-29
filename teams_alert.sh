#!/bin/bash
#
# Script para enviar alertas do Zabbix para o Microsoft Teams

WEBHOOK_URL="AQUI_COLE_A_SUA_URL_DE_WEBHOOK"  # Coloque a URL do seu Webhook do Teams aqui
ZABBIX_URL="https://zbx.yourdomain.io/zabbix/"  # Link do Zabbix para incluir na mensagem

# Parâmetros que o Zabbix passa para o script
HOSTNAME="$1"              # Nome do host
TRIGGER_NAME="$2"          # Nome do gatilho
TRIGGER_STATUS="$3"        # Status do gatilho (Ativado/Desativado)
ITEM_NAME="$4"             # Nome do item monitorado
ITEM_VALUE="$5"            # Valor do item monitorado
EVENT_DATE="$6"            # Data do evento
EVENT_TIME="$7"            # Hora do evento
ALERT_SEVERITY="$8"        # Severidade do alerta

# Definir o status do incidente com base no TRIGGER.STATUS
if [ "$TRIGGER_STATUS" == "PROBLEM" ]; then
    INCIDENT_STATUS="Aberto"
elif [ "$TRIGGER_STATUS" == "RESOLVED" ]; then
    INCIDENT_STATUS="Resolvido"
else
    INCIDENT_STATUS="Atualizado"
fi

# Mensagem personalizada com formatação Markdown, incluindo o link do Zabbix e o status do incidente
json_data=$(cat <<EOF
{
  "text": "🚨 **Alerta do Zabbix** 🚨\n\n**Incidente:** $INCIDENT_STATUS\n\n**Operação:** $TRIGGER_NAME\n\n**Status:** *$TRIGGER_STATUS*\n\n**Host:** $HOSTNAME\n**Item Monitorado:** $ITEM_NAME\n**Valor do Item:** \`$ITEM_VALUE\`\n\n**⚠️ Data e Hora:** $EVENT_DATE $EVENT_TIME\n\n**🔴 Severidade:** $ALERT_SEVERITY\n\n🔧 Para mais detalhes, acesse o painel do Zabbix: [$ZABBIX_URL](https://zbx.stefaninicyber.io/zabbix/)"
}
EOF
)

# Enviar a mensagem para o Teams via Webhook
curl -H "Content-Type: application/json" -X POST -d "$json_data" $WEBHOOK_URL
