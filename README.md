# Tabula One v0.2.79

Tabula One — онлайн-класс с видеосвязью, доской и работой в PDF. Частный преподаватель может установить его на своём сервере и приглашать учеников по ссылке. Учебный центр устанавливает тот же комплект и создаёт отдельные кабинеты для преподавателей. Учителям и ученикам для занятий нужен браузер.

**[Пошаговая установка на новом сервере](INSTALL.md#requirements)** · **[Скачать полный установщик Linux x86_64](https://github.com/alexvectorgsai/tabula-one-releases/releases/download/server-2026.12.07.2/tabula-one-server-v0.2.79-bundle.2.tar.gz)** · **[Скачать его SHA-256](https://github.com/alexvectorgsai/tabula-one-releases/releases/download/server-2026.12.07.2/tabula-one-server-v0.2.79-bundle.2.tar.gz.sha256)**

## Первая установка

1. Подготовьте сервер Linux x86_64 с постоянным публичным IPv4, SSH-доступом, Docker Engine и плагином Compose версии 2.24.4 или выше. Понадобятся домен и три DNS-имени для сайта, медиасервера и TURN. В инструкции есть [подготовка чистой Ubuntu Server 24.04](INSTALL.md#ubuntu) и [настройка DNS и портов](INSTALL.md#network).
2. Скачайте установщик и файл суммы в одну папку на сервере. Оба файла доступны без учётной записи GitHub. Нужный архив называется **`tabula-one-server-v0.2.79-bundle.2.tar.gz`**. Внутри находятся команда `./tabula`, пять готовых образов Docker и инструкции. [Проверка суммы и распаковка в новую папку](INSTALL.md#release-files).
3. По инструкции [задайте свои домены и адрес сервера](INSTALL.md#configuration), [запустите площадку](INSTALL.md#first-start) и [создайте кабинеты](INSTALL.md#first-lesson). Для частных занятий заведите себе администратора и отдельного преподавателя. Для центра заведите преподавателям персональные кабинеты.
4. Откройте собственный сайт как преподаватель, начните пробный урок и отправьте ученику ссылку. Почта понадобится для приглашений преподавателей по email и восстановления паролей. Её можно подключить после первого урока. [Настройка почты через Resend](INSTALL.md#resend).

**Как выбрать архив на GitHub.** Зелёная кнопка **Code → Download ZIP** и автоматические **Source code (zip / tar.gz)** внизу страницы выпуска скачивают документацию и файлы публичного репозитория. Для установки используйте указанный выше файл с `bundle.2` в имени. Для разработки отдельно опубликованы [исходники самого приложения](https://github.com/alexvectorgsai/tabula-one-releases/releases/download/server-2026.12.07.2/tabula-one-server-v0.2.79-source.2.tar.gz).

## Если школа уже работает

Перед изменениями сохраните [согласованную резервную копию](UPDATE.md#backup). Для перехода с ревизии `2026.12.06.3` или более ранней следуйте [переносу в новый полный комплект](UPDATE.md#full-bundle). Он сохраняет ID установки, конфигурацию, кабинеты и материалы. Начиная с ревизии `2026.12.06.4` доступна [проверка обновлений через GitHub](UPDATE.md#updates).

## Руководства и файлы выпуска

- [Руководство пользователя (PDF)](https://github.com/alexvectorgsai/tabula-one-releases/releases/download/server-2026.12.07.2/Tabula-One-Guide-RU.pdf) — уроки, доска, PDF и кабинеты.
- [Техническая инструкция (PDF)](https://raw.githubusercontent.com/alexvectorgsai/tabula-one-releases/main/Tabula-One-Install-RU.pdf) — актуальная версия для скачивания. Для первой установки используйте её или [инструкцию на GitHub](INSTALL.md). Внутри архива хранится версия документа на дату выпуска комплекта.
- [Управление установленным сервером](ADMIN-README-RU.md) — задачи администратора после запуска.
- [Все файлы ревизии 2026.12.07.2](https://github.com/alexvectorgsai/tabula-one-releases/releases/tag/server-2026.12.07.2) · [Контрольные суммы](https://github.com/alexvectorgsai/tabula-one-releases/releases/download/server-2026.12.07.2/SHA256SUMS) · [Лицензия MIT](LICENSE).
