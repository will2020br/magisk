#!/system/bin/sh
# uninstall.sh – remove o timer 6h e limpa arquivos

# mata o timer em execução
pkill -f 99_12h_timer.sh

# remove scripts e logs
rm -f /data/adb/service.d/99_12h_timer.sh
rm -f /data/adb/service.d/force_stop_user.sh
rm -f /data/local/tmp/last_run
rm -f /data/local/tmp/timer_12h.log
rm -f /data/local/tmp/force_stop.log

echo "Timer 6h desinstalado – reinicie se desejar."