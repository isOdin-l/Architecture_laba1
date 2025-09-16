# !/bin/bash

#запись файлов из ../log_test в массив
mapfile -t IN_LOG_FILES < <(find "../log_test" -type f -printf '%T@ %f\n' | sort -n | cut -d' ' -f2-)

#запись файлов из архива в массив
mapfile -t IN_TAR_FILES < <(
    tar -tzf "../backup_test/$BCKP_ARCH_NAME" |
    awk '
        {
            # Убираем пробелы в начале
            gsub(/^[ \t]+/, "")

            # Разбиваем строку: "rw-r--r-- 1 user group 12345 Apr 05 14:30 filename"
            # Определяем, сколько полей — чтобы найти имя файла (последнее)
            n = split($0, parts, " ")

            # Имя файла — последнее поле
            filename = parts[n]

	    #Дата: 5-е, 6-е, 7-е поля — день, месяц, время или год
            month = parts[n-3]
            day   = parts[n-2]
            time_or_year = parts[n-1]

            # Если последнее поле до имени — это год (4 цифры), то используем его
            if (time_or_year ~ /^[0-9]{4}$/) {
                year = time_or_year
                time_part = ""
            } else {
		#TODO: ВЫЗЫВАТЬ ОШИБКИ И ПАДАТЬ
                year = strftime("%Y")  # текущий год
                time_part = time_or_year
            }

            # Собираем дату в формате, который понимает date
            if (time_part != "") { #TODO: УБРАТЬ ПОСЛЕ TODO ВЫШЕ
                date_str = month " " day " " time_part " " year
            } else {
                date_str = month " " day " " year
            }

            # Конвертируем в Unix timestamp
            cmd = "date -d \"" date_str "\" +%s 2>/dev/null"
            if ((cmd | getline ts) > 0) {
                print ts " " filename
            }
            close(cmd)
        }
    ' |
    sort -n |
    cut -d' ' -f2-
)
