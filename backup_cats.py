def main():
    # 1. Подключаемся к диску
    disk = YDConnector(token)

    # Создаём папку (если ещё нет)
    if disk.create_folder(group_name):
        print(f"Папка '{group_name}' готова")

    # 2. Запрашиваем текст у пользователя
    text = input("Введите текст для котика: ").strip()
    if not text:
        print("Текст не может быть пустым!")
        return

    # 3. Формируем имя файла
    filename = f"{text}.jpg"
    local_path = filename
    disk_path = f"{group_name}/{filename}"

    # 4. Скачиваем котика
    cat_url = f"https://cataas.com/cat/cute/says/{text}?size=50&color=white"
    print(f"Скачиваем котика с текстом: {text}")
    response = requests.get(cat_url)

    if response.status_code != 200:
        print("Ошибка скачивания котика!")
        return

    # Сохраняем локально
    with open(local_path, "wb") as f:
        f.write(response.content)
    print(f"Котик сохранён как {filename}")

    # 5. Загружаем на диск
    if disk.upload_file(local_path, disk_path):
        print(f"Котик загружен на Яндекс.Диск: {disk_path}")
    else:
        print("Ошибка загрузки на диск!")
        return

    # 6. Записываем инфу в JSON
    file_info = {
        "filename": filename,
        "text": text,
        "size_bytes": len(response.content),
        "disk_path": disk_path,
        "url": cat_url
    }

    # Читаем существующий лог (если есть)
    try:
        with open("uploads_info.json", "r", encoding="utf-8") as f:
            log = json.load(f)
    except:
        log = []

    # Добавляем новую запись
    log.append(file_info)

    # Сохраняем
    with open("uploads_info.json", "w", encoding="utf-8") as f:
        json.dump(log, f, ensure_ascii=False, indent=2)

    print("Информация сохранена в uploads_info.json")


if __name__ == "__main__":
    main()