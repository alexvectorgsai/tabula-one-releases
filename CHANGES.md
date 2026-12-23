# Tabula One v0.2.100 · 2026.12.23.5

**[Скачать установщик Linux x86_64](https://github.com/alexvectorgsai/tabula-one-releases/releases/download/server-2026.12.23.5/tabula-one-server-v0.2.100-bundle.2026122305.tar.gz)** · [Скачать SHA-256](https://github.com/alexvectorgsai/tabula-one-releases/releases/download/server-2026.12.23.5/tabula-one-server-v0.2.100-bundle.2026122305.tar.gz.sha256)

Читаемые подсказки на карточках учеников

1. Контраст и ширина текста
Было — В подсказке «Компьютер» тёмный фон сжимался до ширины значка. Белые буквы выходили на светлую карточку и становились нечитаемыми. Это могло случиться и с другими длинными подписями.
Что сделали — Отделили подсказку от ограничений размера значка. Добавили непрозрачный тёмный фон, белый текст и перенос длинных фраз.
Стало — Надписи о микрофоне, камере, устройстве и качестве связи целиком помещаются на контрастном фоне.

2. Расположение и закрытие подсказок
Было — Края панели могли обрезать текст, а подсказка над значком могла закрывать имя ученика в компактном режиме.
Что сделали — Учли границы экрана и мини-карточки. Если сверху нет места, подсказка открывается ниже. Обработчик прокрутки подключается до показа.
Стало — Имя и значки выбранного ученика на мини-карточке остаются видимыми. Подсказка закрывается при прокрутке. Размеры карточек не изменились.

Обновление совместимой установки не требует переустановки. Между занятиями откройте «Администрирование → Обновление сервера», нажмите «Проверить обновления» и выберите «Обновить». После установки обновите открытые вкладки. Ревизия 2026.12.23.5.

[Инструкция](https://github.com/alexvectorgsai/tabula-one-releases/blob/server-2026.12.23.5/INSTALL.md) · [Памятка с двумя схемами](https://github.com/alexvectorgsai/tabula-one-releases/releases/download/server-2026.12.23.5/Tabula-One-Setup-Two-Modes-RU.pdf) · [Полное руководство администратора](https://github.com/alexvectorgsai/tabula-one-releases/releases/download/server-2026.12.23.5/Tabula-One-Install-RU.pdf) · [Руководство преподавателя](https://github.com/alexvectorgsai/tabula-one-releases/releases/download/server-2026.12.23.5/Tabula-One-Guide-RU.pdf) · [Исходники](https://github.com/alexvectorgsai/tabula-one-releases/releases/download/server-2026.12.23.5/tabula-one-server-v0.2.100-source.2026122305.tar.gz) · [Суммы](https://github.com/alexvectorgsai/tabula-one-releases/releases/download/server-2026.12.23.5/SHA256SUMS)
