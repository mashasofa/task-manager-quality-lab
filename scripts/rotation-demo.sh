#!/usr/bin/env bash
# Генерация 300 POST-запросов для проверки ротации журнала (аналог раздела 8.5 пособия).
# Перед запуском в другом окне терминала из корня проекта:
#   LOG_DIR=logs-lab LOG_MAX_FILE_SIZE=10KB APP_LOG_LEVEL=DEBUG mvn spring-boot:run
# Запуск: bash scripts/rotation-demo.sh
set -u
BASE="${BASE_URL:-http://localhost:8080/api/tasks}"
COUNT="${COUNT:-300}"

for i in $(seq 1 "$COUNT"); do
  curl -s -o /dev/null -X POST "$BASE" -H 'Content-Type: application/json' \
    -d "{\"title\":\"Rotation test $i\",\"description\":\"Generate log events\",\"priority\":\"NORMAL\"}"
done
echo "Отправлено запросов: $COUNT"
echo "Содержимое logs-lab/archive:"
ls -lh logs-lab/archive 2>/dev/null || echo "(архивов пока нет — увеличьте COUNT, например COUNT=600 bash scripts/rotation-demo.sh)"
