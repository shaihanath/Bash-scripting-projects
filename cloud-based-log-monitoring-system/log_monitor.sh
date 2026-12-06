#!/bin/bash

SNS_TOPIC_ARN="arn:aws:sns:ap-southeast-2:503440159258:log-monitoring"
AWS_REGION="ap-southeast-2"

LOG_FILE="/var/log/syslog"

ERRORS=$(grep -Ei "error|critical|failed" "$LOG_FILE" | tail -n 10)

if [ -n "$ERRORS" ]; then

    echo "Errors Detected!"

    MESSAGE="ALERT: Errors detected on EC2 server.

Server: $(hostname)

Detected Logs:
$ERRORS"

    if /usr/local/bin/aws sns publish \
        --topic-arn "$SNS_TOPIC_ARN" \
        --region "$AWS_REGION" \
        --subject "EC2 log monitoring alerts" \
        --message "$MESSAGE"; then

        echo "Alert sent successfully"

    else
        echo "Failed to send SNS notification."
    fi

else
    echo "No errors detected."
fi
