#!/bin/bash

echo "Available Incidents:"
echo "1) High CPU Spike"
echo "2) Redis CrashLoopBackOff (Unavailable)"
echo ""
read -p "Select an incident to trigger (1-2): " choice

case $choice in
  1)
    echo "Triggering High CPU Spike..."
    bash scripts/generate-cpu-spike.sh
    ;;
  2)
    echo "Triggering Redis CrashLoop..."
    bash scripts/cause-crashloop.sh
    ;;
  *)
    echo "Invalid choice. Exiting."
    ;;
esac
