# SPDX-License-Identifier: Apache-2.0
# Build the kernel and modules from source with matched CN hardware descriptions.

# Kernel: build the MiCode release rather than copying a prebuilt Image.
TARGET_KERNEL_SOURCE := kernel/xiaomi/houji
TARGET_KERNEL_VERSION := 6.1
TARGET_KERNEL_CONFIG := \
    gki_defconfig \
    vendor/pineapple_GKI.config \
    vendor/houji_GKI.config
MERGE_ALL_KERNEL_CONFIGS_AT_ONCE := true
TARGET_KERNEL_CLANG_VERSION := r547379
KERNEL_NO_GCC := true
TARGET_KERNEL_ADDITIONAL_FLAGS := LLVM=1 LLVM_IAS=1 DTC_FLAGS=-@
TARGET_KERNEL_EXT_MODULE_ROOT := $(DEVICE_PATH)/configs/kernel/modules
TARGET_KERNEL_EXT_MODULES := stock securemsm spu wlan-platform rmnet-mem dataipa rmnet-core rmnet-ext wlan bt mmrm mm-drivers synx display graphics video audio dsp camera touch xiaomi-touch stock-extra

# MiCode DTS still lacks the CN DSP/charging graph needed for Android boot.
# Keep the base DTBs and overlays from the same firmware release together.
# Source DTS remains available for explicit bring-up experiments.
HOUJI_BUILD_DT_FROM_SOURCE ?= false
ifeq ($(HOUJI_BUILD_DT_FROM_SOURCE),true)
TARGET_KERNEL_DTB := dtbs
TARGET_DTB_LIST_WILDCARD := vendor/qcom/pineapple vendor/qcom/pineapple-v2
BOARD_KERNEL_SEPARATED_DTBO := true
BOARD_DTBO_CFG := $(DEVICE_PATH)/configs/kernel/dtbo.cfg
else
HOUJI_STOCK_KERNEL := vendor/xiaomi/houji/kernel/stock
BOARD_PREBUILT_DTBIMAGE_DIR := $(HOUJI_STOCK_KERNEL)/dtb
BOARD_PREBUILT_DTBOIMAGE := $(HOUJI_STOCK_KERNEL)/dtbo.img
endif

# Let the kernel build install source-built modules into the DLKM partitions.
BOARD_USES_VENDOR_DLKMIMAGE := true
BOARD_USES_SYSTEM_DLKMIMAGE := true
TARGET_AUTO_COLLECT_KERNEL_MODULE_DEPS := true
BOARD_VENDOR_RAMDISK_KERNEL_MODULES_LOAD := $(strip $(shell cat $(DEVICE_PATH)/configs/kernel/modules.load.boot))
BOARD_RECOVERY_KERNEL_MODULES_LOAD := $(strip $(shell cat $(DEVICE_PATH)/configs/kernel/modules.load.recovery))
BOARD_VENDOR_KERNEL_MODULES_LOAD := $(strip $(shell cat $(DEVICE_PATH)/configs/kernel/modules.load.vendor))
BOARD_SYSTEM_KERNEL_MODULES_LOAD := $(strip $(shell cat $(DEVICE_PATH)/configs/kernel/modules.load.system))
BOARD_VENDOR_RAMDISK_KERNEL_MODULES_BLOCKLIST_FILE := $(DEVICE_PATH)/configs/kernel/modules.blocklist
BOOT_KERNEL_MODULES := $(BOARD_VENDOR_RAMDISK_KERNEL_MODULES_LOAD)
RECOVERY_KERNEL_MODULES := $(BOARD_RECOVERY_KERNEL_MODULES_LOAD)
SYSTEM_KERNEL_MODULES := $(BOARD_SYSTEM_KERNEL_MODULES_LOAD)

