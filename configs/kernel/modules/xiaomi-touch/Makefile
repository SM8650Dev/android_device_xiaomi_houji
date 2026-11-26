# SPDX-License-Identifier: Apache-2.0
.DEFAULT_GOAL := modules
xt_root := $(abspath $(KERNEL_SRC)/../houji-modules/xiaomi-touch)
override M := $(xt_root)

.PHONY: modules modules_install
modules modules_install:
	+$(MAKE) -C $(KERNEL_SRC) KCFLAGS=-Wno-error=format M=$(M) $@
