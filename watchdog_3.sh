#!/bin/bash

while true; do
    for service in apache2 nginx; do
        if systemctl is-active --quiet "$service"; then
            systemctl stop "$service" &&
            echo "$service has been stopped"
        fi
    done
    sleep 1
done