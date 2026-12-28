#!/system/bin/sh
# LauncherAlias 在 manifest 里默认 disabled：这里在开机完成后只给主用户 0 启用图标，
# XSpace/分身用户（如 999）保持默认不显示。
# 必须在 boot-completed 阶段执行：service.sh 太早，PackageManager 还没完成扫描，pm enable 不生效。
LOG=/data/local/tmp/eta/logs/launcher_alias.log
mkdir -p /data/local/tmp/eta/logs 2>/dev/null

OUT="$(pm enable --user 0 com.miui.packageinstaller/com.rosan.installer.ui.activity.LauncherAlias 2>&1)"
RC=$?
{
    echo "[boot-completed] $(date) rc=$RC"
    echo "$OUT"
    dumpsys package com.miui.packageinstaller 2>/dev/null | grep -iE 'LauncherAlias|User 0:' | head -5
} >> "$LOG" 2>&1

[ "$RC" -eq 0 ] && rm "$0"
exit 0
