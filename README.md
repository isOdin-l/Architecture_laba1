# Log Backup and Monitoring System

Система для управления лог-файлами с автоматическим резервным копированием и мониторингом дискового пространства.

## 📁 Скрипты

### 1. `initilaze-log-and-backup-volumes.sh`

Инициализирует папки `/LOG` и `/BACKUP`, создает образы дисков и монтирует их.

**Аргументы:**
- `[path-to-create-log-dir]` - путь к папке, где будет создан `/LOG`
- `[size-log-dir(MB)]` - размер выделяемого дискового пространства под `/LOG` в мегабайтах
- `[path-to-create-backup-dir]` - путь к папке где будет создан `/BACKUP`
- `[size-backup-dir(MB)]` - размер выделяемого дискового пространства под `/BACKUP`

**Пример:**
```bash
./initilaze-log-and-backup-volumes.sh /home/maksim/Desktop 100 /home/maksim/Desktop 300
```
В `/home/maksim/Desktop` будут созданы папки `/LOG`; и `/BACKUP`, в которые вмонтированны разделы размером 100 и 300 MB соответственно)

### 2. `backup-logs.sh`
Главный скрипт, который запускает мониторинг заполненности папки '/LOG' в фоновом режиме.
**Аргументы**
- `[start/stop]` - запустить/остановить скрипт
- `[path-to-log-dir]` - путь к папке `/LOG`
- `[path-to-backup-dir]` - путь к папке `/BACKUP`
- `[size-bound-for-backup(%)]` - процент заполненности папки `/LOG` при котором содержимое будет архивировано в `/BACKUP`
- `[count-of-remaining-log-files-after-backup]` - количество последних созданных файлов, которые будут оставаться в папке `/LOG` вместо ахривации
- `[check-interval]` - интервал в секундах проверки папки `/LOG` на заполненность

**Примеры:** 
```bash
./backup-logs.sh start /home/maksim/Desktop/LOG /home/maksim/Desktop/BACKUP 20 5 1
```
Проверяет папку `/LOG` каждую секунду, если папка заполнена на >=20%, то все кроме 5 самых новых файлов архивируются и переносятся в папку `/BACKUP`
```bash
./backup-logs.sh stop
```
Останавливает мониторинг

### 3. `delete-log-and-backup-volumes.sh`
Является противоположностью `initilaze-log-and-backup-volumes.sh` - удаляет папки `/LOG` и `/BACKUP` и выделенное дисковое пространство.

**Аргументы**
- `[path-to-parrent-log-dir]` - путь к родительской папке папки `/LOG`
- `[path-to-parrent-backup-dir]` - путь к родительской папке папки `/BACKUP`

**Пример:**
```bash
./delete-log-and-backup-volumes.sh /home/maksim/Desktop /home/maksim/Desktop
```
Зачищает папки `/LOG` и `/BACKUP` и образы дисков в `/home/maksim/Desktop`
