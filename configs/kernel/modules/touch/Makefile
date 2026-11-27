# SPDX-License-Identifier: Apache-2.0
# Houji Synaptics TCM2 and Xiaomi THP must share the same source and symbol table.
.DEFAULT_GOAL := modules
touch_root := $(abspath $(KERNEL_SRC)/../houji-modules/houji-touch/qcom/opensource/touch-drivers)
override M := $(touch_root)

.PHONY: modules modules_install
modules modules_install:
	+$(MAKE) -C $(KERNEL_SRC) M=$(M) TOUCH_ROOT=$(touch_root) \
	    CONFIG_ARCH_PINEAPPLE=y CONFIG_TARGET_PRODUCT_HOUJI=y \
	    TARGET_PRODUCT=lineage_houji $@
