# SPDX-License-Identifier: Apache-2.0
# Synaptics TCM touch driver ported from the qcs8550 reference touch-drivers
# (LineageOS mirror of the Qualcomm open-source drop). See docs/dev/os307-gap-analysis.md.
.DEFAULT_GOAL := modules
touch_root := $(abspath $(KERNEL_SRC)/../houji-modules/reference-qcs8550/qcom/opensource/touch-drivers)
override M := $(touch_root)

.PHONY: modules modules_install
modules modules_install:
	+$(MAKE) -C $(KERNEL_SRC) M=$(M) TOUCH_ROOT=$(touch_root) \
	    CONFIG_ARCH_PINEAPPLE=y KCFLAGS=-Wno-error=format $@
