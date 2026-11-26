# SPDX-License-Identifier: Apache-2.0
.DEFAULT_GOAL := modules
spu_root := $(abspath $(KERNEL_SRC)/../houji-modules/spu-kernel)
override M := $(spu_root)

.PHONY: modules modules_install
modules modules_install:
	+$(MAKE) -C $(KERNEL_SRC) KCFLAGS=-Wno-error=format M=$(M) SPU_ROOT=$(spu_root) \
	    CONFIG_ARCH_PINEAPPLE=y $@
