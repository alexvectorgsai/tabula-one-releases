#!/usr/bin/env bash
# SPDX-License-Identifier: MIT
# Run from the existing 0.2.84 directory. Never delete a volume or restore a database.
set -Eeuo pipefail
umask 077
target=2026.12.18.1
source_rev=2026.12.17.1
digest=ab84ee06345149679c96ba41c1b83f9975cbdde10d0de220c7721bd39af9d0df
url="https://github.com/alexvectorgsai/tabula-one-releases/releases/download/server-$target/tabula-one-server-v0.2.85-bundle.1.tar.gz"
old=$(pwd -P)
fail() { printf 'Ошибка. %s\n' "$1" >&2; exit 1; }
if [[ ${1:-} != --backup-confirmed || $# -gt 2 ]]; then
  printf '%s\n' 'Запустите из каталога Tabula One v0.2.84 после проверки внешней резервной копии.' \
    'bash update-085.sh --backup-confirmed [путь-к-архиву-0.2.85.tar.gz]' \
    'Перенос на 0.2.85 обновит LiveKit и на время остановит сайт. Предыдущая папка сохранится.'
  exit 2
fi
[[ $(uname -sm) == "Linux x86_64" && "$old" != / && "$old" != *$'\n'* && "$old" != *$'\r'* ]] || fail 'Нужна локальная установка Linux x86_64.'
for bin in docker find wc sort sync uname tar sha256sum awk grep sed flock mktemp cmp diff readlink; do
  command -v "$bin" >/dev/null || fail "Отсутствует $bin"
done
[[ -z ${DOCKER_HOST:-} || $DOCKER_HOST == unix://* ]] || fail 'Требуется локальный Docker.'
[[ $(docker context inspect --format '{{.Endpoints.docker.Host}}') == unix://* ]] || fail 'Требуется локальный Docker.'
for file in tabula BUNDLE-MANIFEST.json CONTROL-SHA256SUMS deploy deploy/server deploy/server/.env deploy/server/.secrets .tabula-updates .tabula-updates/web-jobs .tabula-web-update; do
  [[ -e $file && ! -L $file ]] || fail "Проверьте папку исходной установки и файл $file"
done
[[ ! -L .tabula-updates/update.lock && ! -L .tabula-updates/web-jobs/agent.pid ]] || fail 'Недопустимая ссылка.'
exec 7>>.tabula-updates/update.lock
flock -n 7 || fail 'Уже выполняется обновление.'
if [[ -f .tabula-updates/LAST ]]; then
  IFS=$'\t' read -r transaction phase < .tabula-updates/LAST
  case "$phase" in complete|aborted|rolled-back|prepared) ;; *) fail 'Завершите предыдущее обновление.' ;; esac
fi
revision() { sed -n 's/^  "revision": "\([0-9.]*\)",$/\1/p' BUNDLE-MANIFEST.json; }
[[ $(revision) == "$source_rev" ]] && grep -Fq '"sourceCommit": "713964cee63c57a1598a2cf4454bfc07ac47a9c4"' BUNDLE-MANIFEST.json || fail 'Этот переход рассчитан на официальную версию 0.2.84.'
sha256sum --check --strict CONTROL-SHA256SUMS >/dev/null
id=$(bash tabula identity)
project=$(sed -n 's/^LC_PROJECT=//p' deploy/server/.env)
unit="tabula-update-$id.service"
systemd=0
if command -v systemctl >/dev/null && [[ -d /run/systemd/system ]]; then systemd=1; fi
admin() { if (( EUID == 0 )); then "$@"; else sudo -- "$@"; fi; }
compose() {
  local files=(-f deploy/server/compose.yaml -f deploy/server/compose.public.yaml -f deploy/server/compose.distribution.yaml)
  if grep -Fxq 'LC_ACCOUNT_MAIL_ENABLED=true' deploy/server/.env; then files+=(-f deploy/server/compose.account-mail.yaml); fi
  docker compose --env-file deploy/server/.env "${files[@]}" "$@"
}
agent_pid() {
  local pid
  read -r pid < .tabula-updates/web-jobs/agent.pid || return 1
  [[ "$pid" =~ ^[1-9][0-9]*$ && "$pid" != 1 && $(readlink -e "/proc/$pid/cwd") == "$PWD" ]] || return 1
  grep -Fxzq -- "$PWD/deploy/server/distribution/web-update-agent.sh" "/proc/$pid/cmdline" || return 1
  if (( systemd )); then [[ $(systemctl show "$unit" -p MainPID --value) == "$pid" ]] || return 1; fi
  printf '%s' "$pid"
}
stop_agent() {
  local pid
  pid=$(agent_pid) || return 1
  if (( systemd )); then admin systemctl stop "$unit" || return 1; else kill -TERM "$pid" || return 1; fi
  for i in {1..30}; do
    if flock -n .tabula-updates/web-jobs/agent.lock true; then return 0; fi
    sleep 1
  done
  return 1
}
idle() {
  compose exec -T api node --env-file=/run/lesson-canvas/api.env --input-type=module -e '
import { Pool } from "pg";
import { RoomServiceClient } from "livekit-server-sdk";
const e=process.env, db=new Pool({connectionString:e.LESSON_CANVAS_DATABASE_URL});
try {
 const {rows:[x]}=await db.query("SELECT (SELECT count(*) FROM lesson_sessions WHERE status=$1)::int AS active,(SELECT count(*) FROM lesson_recordings WHERE status IN ($2,$3,$4))::int AS recording,(SELECT count(*) FROM pgmigrations)::int AS migrations",["active","waiting","recording","processing"]);
 const rooms=await new RoomServiceClient(e.LESSON_CANVAS_LIVEKIT_INTERNAL_URL,e.LESSON_CANVAS_LIVEKIT_API_KEY,e.LESSON_CANVAS_LIVEKIT_API_SECRET,{requestTimeout:5}).listRooms();
 if(e.LESSON_CANVAS_INSTALLATION_ID!==process.argv[1] || x.migrations!==60 || x.active!==0 || x.recording!==0 || rooms.some(r=>r.numParticipants!==0)) throw Error();
} catch { console.error("Проверьте активные уроки, записи, участников, схему БД и соединение с LiveKit."); process.exitCode=1; } finally {await db.end();}' "$id"
}
volumes() {
  local names
  names=$(docker volume ls --filter "label=com.docker.compose.project=$project" --format '{{.Name}}')
  [[ $(wc -l <<<"$names") -eq 10 ]] || fail 'Не найден полный набор томов.'
  LC_ALL=C sort <<<"$names"
}
check_agent() {
  local expected=$1
  for i in {1..30}; do
    if [[ -s .tabula-web-update/heartbeat && $(cat .tabula-web-update/heartbeat) == "$expected" ]] && agent_pid >/dev/null 2>&1; then return 0; fi
    sleep 1
  done
  return 1
}
no_jobs() { [[ ! -e .tabula-web-update/request && ! -e .tabula-updates/web-jobs/request ]] || fail 'Дождитесь завершения проверки обновлений.'; }
no_jobs
bash tabula status >/dev/null
check_agent "$source_rev" || fail 'Агент обновлений исходной установки не подтверждён.'
idle
original_volumes=$(volumes)
[[ -z $(find deploy/server/.secrets -type l -print -quit) ]] || fail 'Обнаружены ссылки в конфигурации.'
[[ $(df -Pk .. | awk 'END {print $4}') -gt 4194304 ]] || fail 'Нужно не менее 4 ГиБ свободного места для подготовки.'
backup=$(mktemp -d "$old/.tabula-updates/transfer-085.XXXXXXXX")
next=$(mktemp -d "$(dirname -- "$old")/tabula-$target.XXXXXXXX")
printf 'Прежняя папка %s\nЦелевая папка %s\nРезервная копия %s\n' "$old" "$next" "$backup"
archive="$backup/package.tar.gz"
if [[ $# == 2 ]]; then
  [[ -f $2 ]] || fail 'Архив комплекта не найден.'
  cp -- "$2" "$archive"
else
  command -v curl >/dev/null || fail 'Для онлайн-загрузки необходим curl.'
  curl --fail --location --proto '=https' --proto-redir '=https' --retry 3 --connect-timeout 30 --output "$archive" "$url"
fi
[[ $(sha256sum < "$archive") == "$digest  -" ]] || fail 'Контрольная сумма архива не совпала. Исходная установка продолжает работу.'
tar --no-same-owner -xzf "$archive" -C "$next"
cd "$next"
[[ $(revision) == "$target" ]]
sha256sum --check --strict SHA256SUMS >/dev/null
missing=0
while IFS=$'\t' read -r role ref expected config; do
  if actual=$(docker image inspect --format '{{.Id}}' "$ref" 2>/dev/null); then
    [[ $actual == "$expected" || $actual == "$config" ]] || fail "Существующий образ $role отличается от комплекта."
  else missing=1; fi
done < IMAGES.tsv
if (( missing )); then bash tabula load; fi
cp -a -- "$old/deploy/server/.env" "$old/deploy/server/.secrets" deploy/server/
[[ $(bash tabula identity) == "$id" ]]
bash tabula status >/dev/null
mkdir -m 700 .tabula-updates
exec 6>>.tabula-updates/update.lock
flock -n 6
cd "$old"
cmp deploy/server/.env "$next/deploy/server/.env"
diff -qr deploy/server/.secrets "$next/deploy/server/.secrets" >/dev/null
if (( EUID != 0 )); then sudo -v; fi
no_jobs
idle
# Stop public entry first. Do not replace the database or change its schema.
phase=closing
recover() {
  local code=$?
  trap - EXIT HUP INT TERM
  trap 'printf "Автоматический возврат не подтверждён. Не удаляйте папки %s и %s. Проверьте состояние служб и резервную копию %s.\\n" "$old" "$next" "$backup" >&2' EXIT
  (( code != 0 )) || code=1
  printf 'Перенос прерван на шаге %s. Проверяю возврат к 0.2.84.\n' "$phase" >&2
  if [[ $phase == switching ]]; then
    cd "$next"
    if [[ -f .tabula-updates/web-jobs/agent.pid ]] && agent_pid >/dev/null; then stop_agent; fi
    compose stop edge api cleanup livekit
  fi
  cd "$old"
  if [[ $phase == closing ]]; then
    compose up -d --wait --no-deps --no-build --pull never edge
  else
    bash tabula start 6>&- 7>&-
  fi
  check_agent "$source_rev"
  [[ $(volumes) == "$original_volumes" ]]
  [[ $(compose exec -T livekit /livekit-server --version) == 'livekit-server version 1.13.6' ]]
  printf 'Возврат к 0.2.84 завершён. Проверьте прежнюю папку %s\n' "$old" >&2
  trap - EXIT
  exit "$code"
}
trap recover EXIT
trap 'exit 1' HUP INT TERM
compose stop edge
idle
no_jobs
phase=stopping
stop_agent
compose stop api cleanup
compose exec -T postgres pg_dump -U postgres -d lesson_canvas -Fc > "$backup/database.dump"
[[ -s "$backup/database.dump" ]]
compose exec -T postgres pg_restore --list < "$backup/database.dump" > "$backup/database-contents.txt"
[[ -s "$backup/database-contents.txt" ]]
sync "$backup/database.dump" "$backup"
cmp deploy/server/.env "$next/deploy/server/.env"
diff -qr deploy/server/.secrets "$next/deploy/server/.secrets" >/dev/null
bash tabula stop
cd "$next"
phase=switching
compose up -d --wait --no-build --pull never postgres storage livekit
compose up --no-deps --no-build --pull never --force-recreate --exit-code-from setup setup
bash deploy/server/distribution/web-update-agent.sh install "$next" 6>&- 7>&-
check_agent "$target"
compose up -d --wait --no-build --pull never --no-deps api cleanup
idle
[[ $(compose exec -T livekit /livekit-server --version) == 'livekit-server version 1.13.10' ]]
[[ $(volumes) == "$original_volumes" && $(bash tabula identity) == "$id" ]]
compose up -d --wait --no-build --pull never --no-deps edge
trap - EXIT HUP INT TERM
printf 'Готово. Версия %s, LiveKit 1.13.10. Используйте каталог %s\n' "$target" "$next"
printf 'Проверьте вход, урок, PDF и обновления. Старая папка %s сохранена. Не запускайте её параллельно.\n' "$old"
