#!/system/bin/sh
# NoMount v2.4.0 在 /product 同名替换 apk 会出现 readdir 双条目，PMS 解析失败。
# 修复：whiteout 原厂 MIUIPackageInstaller.apk，另用 InstallerX.apk 这个新文件名注入模块 apk。
# 无 NoMount（nm 不存在）时静默退出，交给 KernelSU/APatch/Magisk 原生 magic mount 同名覆盖。

MODDIR=${0%/*}
NM=/data/adb/modules/nomount/bin/nm
SRC="$MODDIR/product/priv-app/MIUIPackageInstaller/MIUIPackageInstaller.apk"
V=/product/priv-app/MIUIPackageInstaller
LOG=/data/local/tmp/eta/logs/packageinstaller_nomount_fix.log

[ -x "$NM" ] || exit 0
[ -f "$MODDIR/skip_mount" ] && exit 0
[ -f "$SRC" ] || exit 0

"$NM" rule del "$V/MIUIPackageInstaller.apk" >/dev/null 2>&1
"$NM" rule add --whiteout "$V/MIUIPackageInstaller.apk" >/dev/null 2>&1
"$NM" rule add "$V/InstallerX.apk" "$SRC" >/dev/null 2>&1

mkdir -p /data/local/tmp/eta/logs 2>/dev/null
{
    echo "[post-fs-data] $(date)";
    ls -l "$V" 2>&1 | grep -E "APK|apk";
} >> "$LOG" 2>&1
exit 0
