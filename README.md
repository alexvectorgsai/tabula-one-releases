# Tabula One v0.2.92

**Установочный комплект 2026.12.21.2 · Linux x86_64**

**[Скачать установщик Linux x86_64](https://github.com/alexvectorgsai/tabula-one-releases/releases/download/server-2026.12.21.2/tabula-one-server-v0.2.92-bundle.2026122102.tar.gz)** · [Скачать SHA-256](https://github.com/alexvectorgsai/tabula-one-releases/releases/download/server-2026.12.21.2/tabula-one-server-v0.2.92-bundle.2026122102.tar.gz.sha256)

[Пошаговая инструкция](INSTALL.md) · [Полное руководство в PDF](Tabula-One-Install-RU.pdf) · [Краткая памятка по обоим режимам](https://github.com/alexvectorgsai/tabula-one-releases/releases/download/server-2026.12.21.2/Tabula-One-Setup-Two-Modes-RU.pdf)

Один архив содержит пять готовых образов Docker и мастер установки на русском языке. Для входа в класс учителю и ученику нужен браузер. Файлы, кабинеты и резервные копии остаются на сервере владельца.

## Первая установка

1. Подготовьте [Linux, Docker и Compose от 2.24.4](INSTALL.md#requirements), три новых имени DNS и доступ администратора к сети.
2. Скачайте архив `tabula-one-server-v0.2.92-bundle.2026122102.tar.gz` и его файл `.sha256` по ссылкам выше. Их можно получить без учётной записи GitHub. Кнопка Code → Download ZIP содержит файлы репозитория. Для установки нужен полный архив с образами.
3. [Проверьте сумму, распакуйте архив в пустой каталог и загрузите образы](INSTALL.md#release-files). Затем запустите `./tabula configure` в терминале и выберите один режим.

| Режим | Как выбрать | Что проверить |
| --- | --- | --- |
| **1. Чистый сервер** | Собственный публичный IPv4 назначен интерфейсу, TCP 80 и 443 свободны. | Задайте публичный IP в LC_BIND, проверьте TCP 7881, UDP 7882 и 30000–30099. |
| **2. Рядом с BigBlueButton или другим сайтом** | У площадок один публичный IPv4. У администратора есть доступ к общему шлюзу. | Оставьте локальный адрес из мастера. Настройте HTTP Host, передачу TLS по SNI, медиапорты и возврат через NAT по [схеме сети](INSTALL.md#network). |

4. Сверьте `./tabula routes` с правилами шлюза и межсетевых экранов. Установщик сам их не меняет. Выполните [первый запуск](INSTALL.md#first-start) и [проверку урока с двух устройств](INSTALL.md#first-lesson).
5. Для общего IP проверьте одновременно прежний сайт и новый урок, включая звонок через TURN/TLS. Пока эта проверка не пройдена, не переводите рабочие группы на новую площадку.

## Действующая установка

Мастер выбора сети входит в полный комплект 2026.12.21.2. Подписанное обновление приложения 2026.12.20.3 для совместимых установок v0.2.85–v0.2.91 остаётся доступным через GitHub. Оно сохраняет исходную схему сети. На новом сервере приложение v0.2.92 уже установлено. Не применяйте к нему более ранний пакет.

Перед изменениями сделайте [резервную копию](INSTALL.md#backup). Для смены режима сети нужна отдельная установка с новым именем проекта. Не запускайте мастер повторно поверх действующего каталога.

## Материалы выпуска

- [Инструкция в браузере](https://github.com/alexvectorgsai/tabula-one-releases/releases/download/server-2026.12.21.2/INSTALL.html) · [Руководство пользователя](Tabula-One-Guide-RU.pdf) · [Почта](INSTALL.md#resend)
- [Администрирование и диагностика](ADMIN-README-RU.md) · [Обновление](UPDATE.md) · [Техническая справка](TECHNICAL.md)
- [Изменения](CHANGES.md) · [Все файлы выпуска](https://github.com/alexvectorgsai/tabula-one-releases/releases/tag/server-2026.12.21.2) · [Контрольные суммы](https://github.com/alexvectorgsai/tabula-one-releases/releases/download/server-2026.12.21.2/SHA256SUMS)
- [Исходники приложения и установщика](https://github.com/alexvectorgsai/tabula-one-releases/releases/download/server-2026.12.21.2/tabula-one-server-v0.2.92-source.2026122102.tar.gz) · [Компоненты](SOURCES.md) · [Лицензия MIT](LICENSE)
