# Auto Wi-Fi Toggle for Raspberry Pi

Автоматическое включение и отключение Wi‑Fi в зависимости от состояния проводного Ethernet‑соединения. Если кабель подключён — Wi‑Fi отключается. Если кабель отключён — Wi‑Fi включается.

## 📌 Возможности
- Автоматическое переключение Wi‑Fi через `rfkill`
- Определение состояния Ethernet через `ethtool`
- Логирование только при изменении состояния
- Работает через systemd timer (минимальная нагрузка)
- Подходит для Raspberry Pi OS Lite и Desktop

## ⚙️ Установка
1. Установить `rfkill` и убедиться, что установлен `ethtool`.
2. Поместить скрипт `auto-wifi.sh` в `/usr/local/bin`.
3. Добавить `auto-wifi.service` и `auto-wifi.timer` в `/etc/systemd/system`.
4. Активировать таймер:
   ```bash
   sudo systemctl daemon-reload
   sudo systemctl enable --now auto-wifi.timer
   ```

## 🔍 Проверка
Проверить работу таймера:
```bash
systemctl status auto-wifi.timer
```

Последние события:
```bash
journalctl -t auto-wifi -n 20
```

Статус Wi‑Fi:
```bash
rfkill list
```

## 🧹 Удаление
```bash
sudo systemctl disable --now auto-wifi.timer
```
Удалить файлы:
```bash
sudo rm /etc/systemd/system/auto-wifi.*
sudo rm /usr/local/bin/auto-wifi.sh
```

