# Kernel packaging metadata

`mode.mk` currently enables the MiCode source-kernel path by default. The
matched stock fallback bundle uses CN `OS3.0.307.0.WNCCNXM`: kernel
`6.1.138-android14-11-g0c3d559bcd85-ab14529422`, matched DTB/DTBO,
340 ramdisk, 314 vendor_dlkm and 60 system_dlkm modules. Its original
load metadata is preserved inside `vendor/xiaomi/houji/kernel/stock/`.
See `docs/dev/stock-kernel.md` and `docs/dev/vendor-baseline.md`.

The standalone lists in this directory and controlled prebuilt fallback
wrappers belong to the MiCode source path. They were audited against Global
`OS3.0.305.0.WNCMIXM`. The 6.1.25 source release still needs external driver
and KMI work; missing module checks remain enabled. See `docs/dev/bringup.md`.

Source mode builds Image and its module set while packaging the matched CN
OS3.0.307 DTB/DTBO pair by default. Incomplete MiCode device descriptions
prevent Android startup. The matched pair boots the source 6.1.25 kernel with
the ordinary 105-module userdebug ramdisk, enforcing SELinux and secure ADB.
Houji TCM2/Xiaomi THP restores physical touch; the CN N3 panel ID fix removes
false ESD recovery and screen flicker. See docs/dev/houji-touch.md and bringup.md.
Set `HOUJI_BUILD_DT_FROM_SOURCE=true` only for source-DTS bring-up. This switch
does not select the stock kernel or change module provenance.
