# Houji THP touch bring-up

The CN S3910P firmware reports 1564-byte raw sensor frames as report 0xc0.
The generic qcs8550 TCM1 driver could register an input device after its DMA,
power and panel/reset fixes, but never received ordinary 0x11 touch reports.
That driver alone cannot replace the Xiaomi THP chain.

Source mode now builds synaptics_tcm2.ko and xiaomi_touch.ko together from
onelots/android_kernel_xiaomi_sm8650-modules at
`dee2cc21e4e522f9d0ba1cb13ff491160ca54151`, using its explicit houji profile.
The THP mmap/ioctl/raw-data interfaces connect to the existing CN
`vendor.xiaomi.hw.touchfeature-service` and libtouchreport.so algorithm.
The earlier feature-only xiaomi-touch wrapper and seven TCM1 split modules
are no longer selected. See the touch source repository's
`docs/dev/houji-standalone.md` for the UAPI source and build adaptations.

Compile, modpost, link and BTF passed against the product MiCode 6.1.25
kernel. Ordinary userdebug with the 105-module early ramdisk boots with
SELinux enforcing and ro.adb.secure=1. The original CN algorithm service
processes frames and returns touch points through the real THP interfaces.
Actual DOWN/MOVE/UP events were captured, and the user confirmed accurate
clicking and scrolling, including after the display ESD recovery fix.
The axes use the DT super-resolution factor of 100 (119999 by 266999).
FOD, advanced gestures and game modes have not been fully tested.

When switching an existing output tree, remove the obsolete generated TCM1
and feature-only xiaomi_touch modules from product/module install staging
before rebuilding. A clean build has no such stale outputs. Keep version,
CRC, CFI and missing-module checks enabled.

The manifest pins the public input; local standalone build fixes must be
published and the revision updated before a fresh sync reproduces them.
