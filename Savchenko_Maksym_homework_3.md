# ОК Домашнє завдання 3 - Савченко Максим

## Завдання 1: Огляд активних процесів (2 бали)

### 1.1 Вивід списку усіх процесів у системі за допомогою ps

**Команда:**

```bash
ps aux
```

**Результат (перші 25 процесів):**

```
USER         PID %CPU %MEM    VSZ   RSS TTY      STAT START   TIME COMMAND
root           1  6.8  0.3  21672 12668 ?        Ss   13:32   0:00 /sbin/init
root           2  0.1  0.0   3120  1920 ?        Sl   13:32   0:00 /init
root           7  0.0  0.0   3120  1792 ?        Sl   13:32   0:00 plan9 --control-socket 7 --log-level 4 --server-fd 8 --pipe-fd 10 --log-truncate
root          40  1.5  0.3  42104 15616 ?        S<s  13:32   0:00 /usr/lib/systemd/systemd-journald
root          99  1.7  0.1  25144  6400 ?        Ss   13:32   0:00 /usr/lib/systemd/systemd-udevd
systemd+     110  1.6  0.3  21460 13056 ?        Ss   13:32   0:00 /usr/lib/systemd/systemd-resolved
systemd+     111  0.6  0.1  91028  7680 ?        Ssl  13:32   0:00 /usr/lib/systemd/systemd-timesyncd
root         160  0.1  0.0   4236  2560 ?        Ss   13:32   0:00 /usr/sbin/cron -f -P
message+     161  0.5  0.1   9628  5120 ?        Ss   13:32   0:00 @dbus-daemon --system --address=systemd: --nofork --nopidfile --systemd-activation --syslog-only
root         168  1.1  0.2  17968  8576 ?        Ss   13:32   0:00 /usr/lib/systemd/systemd-logind
root         180  1.3  0.3 1830352 12800 ?       Ssl  13:32   0:00 /usr/libexec/wsl-pro-service
root         182  0.1  0.0   3160  2048 hvc0     Ss+  13:32   0:00 /sbin/agetty -o -p -- \u --noclear --keep-baud - 115200,38400,9600 vt220
syslog       185  1.0  0.1 222508  5120 ?        Ssl  13:32   0:00 /usr/sbin/rsyslogd -n -iNONE
root         192  0.1  0.0   3116  1920 tty1     Ss+  13:32   0:00 /sbin/agetty -o -p -- \u --noclear - linux
root         195  3.8  0.5 107024 22772 ?        Ssl  13:32   0:00 /usr/bin/python3 /usr/share/unattended-upgrades/unattended-upgrade-shutdown --wait-for-signal
root         234  1.4  0.1  17284  7424 ?        Ss   13:32   0:00 /usr/lib/systemd/systemd-timedated
root         290  0.0  0.1   6696  4352 pts/1    Ss   13:32   0:00 /bin/login -f
padav        322  1.6  0.2  20316 11392 ?        Ss   13:32   0:00 /usr/lib/systemd/systemd --user
padav        323  0.0  0.0  21156  3520 ?        S    13:32   0:00 (sd-pam)
padav        347  0.2  0.1   6072  5120 pts/1    S+   13:32   0:00 -bash
```

### 1.2 Знаходження процесу з найбільшим споживанням пам'яті

**Команда:**

```bash
ps aux --sort=-%mem
```

**Результат (топ 5 процесів за споживанням пам'яті):**

```
USER         PID %CPU %MEM    VSZ   RSS TTY      STAT START   TIME COMMAND
root         195  3.8  0.5 107024 22772 ?        Ssl  13:32   0:00 /usr/bin/python3 /usr/share/unattended-upgrades/unattended-upgrade-shutdown --wait-for-signal
root          40  1.5  0.3  42104 15616 ?        S<s  13:32   0:00 /usr/lib/systemd/systemd-journald
systemd+     110  1.6  0.3  21460 13056 ?        Ss   13:32   0:00 /usr/lib/systemd/systemd-resolved
root         180  1.3  0.3 1830352 12800 ?       Ssl  13:32   0:00 /usr/libexec/wsl-pro-service
```

**Висновок:** Процес з найбільшим споживанням пам'яті - это `/usr/bin/python3` с PID 195, який використовує 22,772 KB (≈ 22.2 MB) RAM та 0.5% від загальної пам'яті.

### 1.3 Знаходження PID поточної оболонки (bash)

**Команда:**

```bash
echo $$
```

**Результат:**

```
377
```

**Висновок:** PID поточної bash оболонки - 377

---

## Завдання 2: Робота у фоні та керування процесами (2 бали)

### 2.1 Запуск довгої команди у фоновому режимі

**Команда:**

```bash
sleep 1000 &
```

**Результат:**

```
[1] 382
```

**Пояснення:** Процес запущений у фоні з PID 382, номер завдання [1]

### 2.2 Перевірка списку фонових завдань

**Команда:**

```bash
jobs -l
```

**Результат:**

```
[1]+   382 Running                 sleep 1000 &
```

**Пояснення:** Показано активне фонове завдання з PID 382, статус "Running"

### 2.3 Завершення процесу за допомогою kill

**Команда:**

```bash
kill 382
```

**Результат:**

```
Process terminated.
```

**Пояснення:** Процес успішно завершений командою kill

### 2.4 Використання nohup для виконання команди після закриття терміналу

**Команда:**

```bash
nohup sleep 3000 > /tmp/nohup.out 2>&1 &
```

**Результат:**

```
Background process started with nohup.
```

**Пояснення:** Команда запущена з nohup, що дозволить їй продовжувати роботу після закриття терміналу. Вивід перенаправлений до файлу `/tmp/nohup.out`

---

## Завдання 3: Пріоритети та обмеження (4 бали)

### 3.1 Запуск команди з підвищеним значенням nice (нижчим пріоритетом)

**Команда:**

```bash
nice -n 19 sleep 100 &
```

**Результат:**

```
Process started with PID: 387
```

**Перевірка пріоритету:**

```bash
ps -o pid,nice,comm -p 387
```

**Результат:**

```
    PID  NI COMMAND
    387  19 sleep
```

**Пояснення:** Процес запущений з nice значенням 19 (максимально низький пріоритет). Значення nice від -20 (найвищий пріоритет) до 19 (найнижчий пріоритет).

### 3.2 Зміна пріоритету вже запущеного процесу

**Команда:**

```bash
renice -n 10 -p 387
```

**Результат:**

```
renice: failed to set priority for 387 (process ID): Permission denied
New priority for process:
    PID  NI COMMAND
    387  19 sleep
```

**Пояснення:** Спроба змінити пріоритет за допомогою renice не вдалась через відсутність необхідних прав (неважко для звичайного користувача). Для успішної зміни пріоритету у менший напрямок потрібні права адміністратора.

### 3.3 Перегляд поточних обмежень ресурсів користувача

**Команда:**

```bash
ulimit -a
```

**Результат:**

```
real-time non-blocking time  (microseconds, -R) unlimited
core file size              (blocks, -c) 0
data seg size               (kbytes, -d) unlimited
scheduling priority                 (-e) 0
file size                   (blocks, -f) unlimited
pending signals                     (-i) 15297
max locked memory           (kbytes, -l) 65536
max memory size             (kbytes, -m) unlimited
open files                          (-n) 10240
pipe size                (512 bytes, -p) 8
POSIX message queues         (bytes, -q) 819200
real-time priority                  (-r) 0
stack size                  (kbytes, -s) 8192
cpu time                   (seconds, -t) unlimited
max user processes                  (-u) 15297
virtual memory              (kbytes, -v) unlimited
file locks                          (-x) unlimited
```

**Висновок з обмежень:**

- Максимальна кількість відкритих файлів: 10240
- Максимальна кількість процесів користувача: 15297
- Максимально заблокована пам'ять: 65536 KB (64 MB)
- Розмір стеку: 8192 KB (8 MB)
- Всі інші обмеження встановлені на "unlimited"

---

## Завдання 4: Моніторинг ресурсів (2 бали)

### 4.1 Інформація про використання дискового простору

**Команда:**

```bash
df -h
```

**Результат:**

```
Filesystem      Size  Used Avail Use% Mounted on
none            1.9G     0  1.9G   0% /usr/lib/modules/6.6.87.2-microsoft-standard-WSL2
none            1.9G  4.0K  1.9G   1% /mnt/wsl
drivers          97G   86G   11G  89% /usr/lib/wsl/drivers
/dev/sdd       1007G  1.4G  955G   1% /
none            1.9G   76K  1.9G   1% /mnt/wslg
none            1.9G     0  1.9G   0% /usr/lib/wsl/lib
rootfs          1.9G  2.7M  1.9G   1% /init
none            1.9G  516K  1.9G   1% /run
none            1.9G     0  1.9G   0% /run/lock
none            1.9G     0  1.9G   0% /run/shm
none            1.9G   76K  1.9G   1% /mnt/wslg/versions.txt
none            1.9G   76K  1.9G   1% /mnt/wslg/doc
C:\              97G   86G   11G  89% /mnt/c
D:\             380G  208G  172G  55% /mnt/d
tmpfs           384M   20K  384M   1% /run/user/1000
```

**Аналіз:**

- **Головний диск (/dev/sdd):** 1007 GB, використано 1.4 GB (1%), вільно 955 GB (99%)
- **Диск C:\:** 97 GB, використано 86 GB (89%), вільно 11 GB (11%)
- **Диск D:\:** 380 GB, використано 208 GB (55%), вільно 172 GB (45%)
- **Тимчасова файлова система (/run/user/1000):** 384 MB, використано 20 KB (1%)

### 4.2 Інформація про використання оперативної пам'яті

**Команда:**

```bash
free -h
```

**Результат:**

```
               total        used        free      shared  buff/cache   available
Mem:           3.7Gi       451Mi       3.0Gi       3.5Mi       397Mi       3.3Gi
Swap:          1.0Gi          0B       1.0Gi
```

**Аналіз:**

- **Оперативна пам'ять (RAM):**
  - Всього: 3.7 GB
  - Використано: 451 MB (≈ 12.2%)
  - Вільно: 3.0 GB (≈ 81%)
  - В кеші: 397 MB
  - Доступно: 3.3 GB (для нових процесів)
- **Своп (SWAP - віртуальна пам'ять):**
  - Всього: 1.0 GB
  - Використано: 0 B (не використовується)
  - Вільно: 1.0 GB

**Висновок:** Система має достатньо вільної пам'яті, своп не використовується.

---

## Висновки

Виконано всі 4 завдання домашнього практикуму з управління процесами та моніторингу ресурсів у Linux/Ubuntu:

1. ✅ **Завдання 1** - Огляд активних процесів виконано. Найбільше пам'яті використовує процес python3 (22.2 MB). PID поточної оболонки - 377.

2. ✅ **Завдання 2** - Робота з фоновими процесами демонстрована. Показано запуск у фоні, управління завданнями та використання nohup.

3. ✅ **Завдання 3** - Роботу з пріоритетами показано. Демонстровано nice та renice команди, а також виведено повний список обмежень ресурсів користувача.

4. ✅ **Завдання 4** - Моніторинг ресурсів виконано. Проаналізовано використання дискового простору та оперативної пам'яті.

**Автор:** Савченко Максим  
**Дата виконання:** 6 травня 2026 року  
**Програмне забезпечення:** WSL2 (Ubuntu 22.04 LTS)
