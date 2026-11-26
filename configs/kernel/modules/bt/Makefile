# SPDX-License-Identifier: Apache-2.0
.DEFAULT_GOAL := modules
bt_root := $(abspath $(KERNEL_SRC)/../houji-modules/bt-kernel)
override M := $(bt_root)

.PHONY: modules modules_install
modules modules_install:
	+$(MAKE) -C $(KERNEL_SRC) KCFLAGS="-Wno-error=format -I$(bt_root)/include -I$(bt_root)/../wlan/platform/inc" M=$(M) \
	    CONFIG_MSM_BT_POWER=m CONFIG_BTFM_SLIM=m CONFIG_ARCH_PINEAPPLE=y KBUILD_EXTRA_SYMBOLS=$(bt_root)/../wlan/platform/Module.symvers $@
