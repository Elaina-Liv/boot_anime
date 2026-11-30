ANIM="system/product/media/bootanimation.zip"

[ -f "$MODPATH/$ANIM" ] || abort "! 模块包内缺少 bootanimation.zip,安装包可能不完整"

if command -v unzip >/dev/null 2>&1; then
    unzip -l "$MODPATH/$ANIM" 2>/dev/null | grep -q "desc.txt" \
      || abort "! bootanimation.zip 内没有 desc.txt,不是合法的开机动画包"
fi

set_perm "$MODPATH/$ANIM" 0 0 0644 u:object_r:system_file:s0
chmod 0644 "$MODPATH/$ANIM" 2>/dev/null
chcon u:object_r:system_file:s0 "$MODPATH/$ANIM" 2>/dev/null
[ -r "$MODPATH/$ANIM" ] || abort "! 载荷不可读: $ANIM"

# 本机 /system/media 是 /product/media 的符号链接,所以载荷固定在 product 路径;
# recovery 里 /system 没有挂载,不能靠 [ -L /system/media ] 判断布局。
ui_print "- 载荷: /product/media/bootanimation.zip (mode 644)"
ui_print "- 重启生效;在 KernelSU/Magisk 管理器里禁用本模块即可还原"
:
