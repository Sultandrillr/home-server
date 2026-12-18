#!/bin/bash
cd /home/sultan/docker/minecraft/dnd || exit 1

case "$SSH_ORIGINAL_COMMAND" in
  up)     docker compose up -d ;;
  down)   docker compose down ;;
  status) docker compose ps ;;
  logs)   docker compose logs --tail=50 ;;
  *)      echo "Usage: up|down|status|logs" ;;
esac
