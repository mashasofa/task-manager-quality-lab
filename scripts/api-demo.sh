#!/usr/bin/env bash
# Проверка REST API, HTTP-кодов и X-Request-Id (аналог PowerShell-команд из пособия, раздел 8).
# Перед запуском в другом окне терминала: mvn spring-boot:run
# Запуск: bash scripts/api-demo.sh
set -u
BASE="${BASE_URL:-http://localhost:8080/api/tasks}"

echo "== 1) Создание задачи с кириллицей (ожидается 201)"
curl -s -i -X POST "$BASE" \
  -H 'Content-Type: application/json; charset=utf-8' \
  -d '{"title":"Проверка качества","description":"Статический анализ","priority":"HIGH"}'
echo; echo

echo "== 2) Заголовок X-Request-Id в ответе на GET /api/tasks"
curl -s -D - -o /dev/null "$BASE" | grep -i 'x-request-id'
echo

echo "== 3) Фильтр priority=HIGH (ожидается 200 и только HIGH)"
curl -s -w '\nHTTP %{http_code}\n' "$BASE?priority=HIGH"
echo

echo "== 4) Неверный приоритет URGENT с собственным X-Request-Id: demo-req-400 (ожидается 400)"
curl -s -i -H 'X-Request-Id: demo-req-400' "$BASE?priority=URGENT"
echo; echo

echo "== 5) Следующий независимый запрос: requestId должен быть уже другим"
curl -s -D - -o /dev/null "$BASE" | grep -i 'x-request-id'
echo

echo "== 6) Несуществующий id 999999 (ожидается 404)"
curl -s -i "$BASE/999999"
echo; echo

echo "== 7) Пустое название задачи (ожидается 400)"
curl -s -i -X POST "$BASE" -H 'Content-Type: application/json' -d '{"title":"   ","description":"x"}'
echo; echo

echo "== Записи журнала по запросу demo-req-400:"
grep 'demo-req-400' "${LOG_DIR:-logs}/task-manager.log" || echo "(файл журнала не найден — проверьте каталог LOG_DIR)"
