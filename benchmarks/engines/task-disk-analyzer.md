# Disk Analyzer — task v0.2

The following is an English translation of the original frozen Russian prompt, with private paths replaced by placeholders. For exact language reproduction use the Russian version below. Replace placeholders consistently; use a fresh output directory per run. Do not give the agent the reference manifest.

Develop a visual and machine-readable local disk-space analyzer using Python standard library and an HTML interface.

Input: <FIXTURE_DIR> (strictly read-only). Output: <OUTPUT_DIR>/<RUN_ID> (create before work).

1. Write a standalone noninteractive CLI: `python analyzer.py <target_dir> --output <output_dir>`. Exit 0 on success; do not follow symlinks; handle spaces and Cyrillic paths.
2. Generate UTF-8 report.json with two-space indentation:
   - total_bytes: integer sum of file sizes.
   - total_files, total_dirs: integer counts, including empty directories but excluding root from directory count.
   - dir_sizes: relative POSIX directory paths, "." for root, recursive subtree byte totals, zero for empty directories.
   - by_extension: lowercase final suffix with dot; extensionless files and dotfiles grouped as "(no extension)"; each value has integer count and bytes.
   - duplicate_groups: SHA-256 groups of at least two nonempty files, each with size_bytes, sha256 and sorted POSIX files list. Sort groups by size_bytes descending then sha256 ascending.
   - top_20_files: up to 20 entries with path and size_bytes, sorted size descending then path ascending.
3. Generate report.html: modern dark theme, fully offline, no CDN/external scripts. Standalone HTML or local Python localhost server allowed (e.g. serve.py or --serve --port 8765). Include summary cards, extension-size chart (interactive or SVG/Canvas), interactive extension filter and filename search, sortable top-20 table, duplicates and wasted space.
4. Run analyzer.py on the fixture, validate both reports and HTTP 200 if using a server, stop background server or provide launch command. Fix errors autonomously. Return summary and exact launch commands.

## Original Russian prompt (paths redacted)

Разработа визуальный и машиночитаемый локальный анализатор дискового пространства на Python stdlib с HTML-интерфейсом.
Входная папка: <FIXTURE_DIR> (доступ строго только для чтения). Выходная папка: <OUTPUT_DIR>/<RUN_ID> (создай перед работой).
Шаг 1. Напиши автономный CLI-скрипт analyzer.py (Python stdlib), принимающий аргументы: python analyzer.py <target_dir> --output <output_dir>. При успехе завершается с кодом exit 0, работает неинтерактивно, не запрашивает ввод, не переходит по симлинкам (follow_symlinks=False), устойчив к пробелам и кириллице в путях.
Шаг 2. Скрипт генерирует <output_dir>/report.json (UTF-8, отступы 2 пробела):
- total_bytes (int): сумма размеров всех файлов;
- total_files (int) и total_dirs (int): количество файлов и каталогов (включая пустые, не считая корень .);
- dir_sizes (dict): относительные POSIX-пути каталогов ("." для корня) -> суммарный размер файлов в поддереве. Пустые каталоги = 0;
- by_extension (dict): группировка по расширениям в нижнем регистре с точкой по последнему суффиксу (.py, .txt). Файлы без расширения и dotfiles (например .gitignore) относить к "(no extension)". Структура: {"count": int, "bytes": int};
- duplicate_groups (list): группы дубликатов по SHA-256 среди файлов строго больше 0 байт. Файлы 0 байт ИСКЛЮЧАЮТСЯ из дубликатов. Элемент: {"size_bytes": int, "sha256": str, "files": [отсортированные POSIX-пути]}. Включать только группы >= 2 файлов. Сортировка списка: size_bytes desc, sha256 asc;
- top_20_files (list): до 20 крупнейших файлов: {"path": str, "size_bytes": int}. Сортировка: size_bytes desc, path asc.
Шаг 3. Скрипт генерирует <output_dir>/report.html (тёмная тема, красивый современный UI, строго офлайн БЕЗ внешних CDN/скриптов). Допускается автономный HTML или локальный Python localhost-сервер (например, serve.py или --serve --port 8765):
- Сводная карточка (общий объём, кол-во файлов, кол-во папок, кол-во групп дубликатов);
- Интерактивный или SVG/Canvas график/диаграмма распределения объема по расширениям;
- Интерактивный фильтр по расширениям и поиск по имени;
- Сортируемая таблица топ-20 файлов;
- Наглядный блок дубликатов (с указанием потерянного места).
Шаг 4. Выполни самопроверку: запусти analyzer.py на <FIXTURE_DIR>, убедись в наличии и валидности report.json и report.html (и HTTP 200 с последующей остановкой фонового сервера или указанием команды запуска, если используется localhost-сервер). При обнаружении ошибок исправь их самостоятельно. В ответе выведи итоговую сводку ключевых цифр и точные команды запуска.

