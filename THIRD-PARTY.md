# Сторонние компоненты Tabula One

Собственный код Tabula One распространяется по [MIT](LICENSE). Библиотеки,
системные программы и контейнерные образы сохраняют лицензии их авторов.
Версии зависимостей зафиксированы в lockfile. Идентификаторы пяти поставляемых
Linux-образов и контрольные суммы находятся в `BUNDLE-MANIFEST.json` установщика.

| Компонент                              | Зафиксированная версия                     | Источник                                                                          |
| -------------------------------------- | ------------------------------------------ | --------------------------------------------------------------------------------- |
| Node.js                                | 24.16.0, Debian bookworm-slim              | <https://github.com/nodejs/node/tree/v24.16.0>                                    |
| PostgreSQL                             | 18.6                                       | <https://github.com/postgres/postgres/tree/REL_18_6>                              |
| Garage                                 | 2.3.0, исходный образ по digest            | <https://garagehq.deuxfleurs.fr/download/>                                        |
| LiveKit server                         | 1.13.6                                     | <https://github.com/livekit/livekit/tree/v1.13.6>                                 |
| Caddy                                  | 2.10.2                                     | <https://github.com/caddyserver/caddy/tree/v2.10.2>                               |
| caddy-l4                               | `206d6b05731550ca7ccd8eb8579a7d3920849f6e` | <https://github.com/mholt/caddy-l4/tree/206d6b05731550ca7ccd8eb8579a7d3920849f6e> |
| FFmpeg, Poppler и системные библиотеки | Реальные версии в `app.json`               | <https://sources.debian.org/>                                                     |
| JS-зависимости                         | Lockfile исходников v0.2.77                    | Метаданные и тексты в JSON-уведомлениях                                           |

## Уведомления и исходники

В комплекте есть `THIRD-PARTY-NOTICES.txt` и каталог `notices/` с текстами
лицензий, сведениями о runtime- и build-зависимостях, включая лицензии Garage,
PostgreSQL и LiveKit. Garage использует AGPL. Для FFmpeg, Poppler и других
системных компонентов применяются лицензии соответствующих пакетов.

Откройте Assets [официального выпуска](https://github.com/alexvectorgsai/tabula-one-releases/releases/tag/server-2026.12.06.2).
Пять файлов `tabula-one-component-sources-2026.10.24.3-part-01.tar.gz` …
`part-05.tar.gz` содержат соответствующие исходники и рецепты сборки.
Каждая часть представляет собой самостоятельный tar.gz. В файле `SOURCES.json`
для каждого входного файла указаны часть, путь, размер и SHA-256. В `SHA256SUMS`
указаны контрольные суммы самих архивов. Исходники серверной редакции Tabula One
перечислены в [справке к выпуску](SOURCE-README.md).
