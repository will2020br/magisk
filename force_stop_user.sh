#!/system/bin/sh
# force_stop_user.sh – limpa 1x e sai

LOG=/data/local/tmp/force_stop.log
WHITELIST="
com.whatsapp
app.lawnchair
br.com.neon
com.nu.production
com.android.bluetooth
"

echo "$(date): limpeza iniciada" >> "$LOG"

USER_APPS=$(pm list packages -3 | sed 's/package://')

for PKG in $USER_APPS; do
    echo "$WHITELIST" | grep -qx "$PKG" && continue
    rm -rf /data/data/$PKG/cache/* 2>/dev/null || :
    rm -rf /data/data/$PKG/code_cache/* 2>/dev/null || :
    am force-stop "$PKG"
done

am broadcast -a action.toast --es message "Limpeza 6h: concluída ✅" >/dev/null 2>&1 || \
su -c 'am broadcast -a action.toast --es message "Limpeza 6h: concluída ✅"' 2>/dev/null || :

echo "$(date): limpeza finalizada" >> "$LOG"
# script encerra aqui – não há loop