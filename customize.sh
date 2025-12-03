#!/system/bin/sh
SERVDIR=/data/adb/service.d
mkdir -p $SERVDIR

# copia o script de limpeza
cp $MODPATH/force_stop_user.sh $SERVDIR/force_stop_user.sh
chmod 755 $SERVDIR/force_stop_user.sh

# cria o timer 12 h
cat > $SERVDIR/99_12h_timer.sh <<'TIMER'
#!/system/bin/sh
LOG=/data/local/tmp/timer_12h.log
LAST=/data/local/tmp/last_run
INTERVAL=43200        # 12 h em seg
CHECK=900             # 15 min
until [ "$(getprop sys.boot_completed)" = "1" ]; do sleep 5; done
sleep 60              # 1 min antes da 1ª verificação
while true; do
  NOW=$(date +%s)
  [ -f "$LAST" ] && LAST_TS=$(cat "$LAST") || LAST_TS=0
  ELAPSED=$((NOW - LAST_TS))
  if [ "$ELAPSED" -ge "$INTERVAL" ]; then
    echo "$(date): 12 h completos – executando limpeza" >> "$LOG"
    /system/bin/sh /data/adb/service.d/force_stop_user.sh >> "$LOG" 2>&1
    date +%s > "$LAST"
  else
    REMAIN=$((INTERVAL - ELAPSED))
    echo "$(date): faltam ${REMAIN}s para próxima limpeza" >> "$LOG"
  fi
  sleep "$CHECK"
done &
TIMER
chmod 755 $SERVDIR/99_12h_timer.sh