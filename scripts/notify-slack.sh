#!/bin/bash

WEBHOOK_URL=$1
PLAN_OUTPUT=$2
REPO=$3
RUN_URL=$4
TIMESTAMP=$(date -u '+%Y-%m-%d %H:%M UTC')

curl -s -X POST \
  -H "Content-Type: application/json" \
  -d "{
    \"blocks\": [
      {
        \"type\": \"header\",
        \"text\": {
          \"type\": \"plain_text\",
          \"text\": \"Infrastructure Drift Detected\"
        }
      },
      {
        \"type\": \"section\",
        \"fields\": [
          {
            \"type\": \"mrkdwn\",
            \"text\": \"*Repository:*\n${REPO}\"
          },
          {
            \"type\": \"mrkdwn\",
            \"text\": \"*Detected at:*\n${TIMESTAMP}\"
          }
        ]
      },
      {
        \"type\": \"section\",
        \"text\": {
          \"type\": \"mrkdwn\",
          \"text\": \"*What changed:*\n\`\`\`${PLAN_OUTPUT}\`\`\`\"
        }
      },
      {
        \"type\": \"actions\",
        \"elements\": [
          {
            \"type\": \"button\",
            \"style\": \"danger\",
            \"text\": {
              \"type\": \"plain_text\",
              \"text\": \"View Pipeline Run\"
            },
            \"url\": \"${RUN_URL}\"
          }
        ]
      }
    ]
  }" \
  "$WEBHOOK_URL"
