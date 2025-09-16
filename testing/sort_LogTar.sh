# !/bin/bash

#запись файлов из ../log_test в массив
mapfile -t IN_LOG_FILES < <(find "../log_test" -type f -printf '%T@ %f\n' | sort -n | cut -d' ' -f2-)

#запись файлов из архива в массив
mapfile -t IN_TAR_FILES < <(tar -tvzf ../backup_test/202509151400.tar.gz |
awk '{
        date_str = $4$5
        gsub(/[ :-]/, "",date_str)
        print date_str " " $6
}' | sort -n | cut -d' ' -f2-)
