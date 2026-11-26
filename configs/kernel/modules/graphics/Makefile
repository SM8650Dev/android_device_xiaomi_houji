# SPDX-License-Identifier: Apache-2.0
.DEFAULT_GOAL := modules
graphics_root := $(abspath $(KERNEL_SRC)/../houji-modules/oneplus-sm8650/vendor/qcom/opensource/graphics-kernel)
mm_drivers_root := $(abspath $(KERNEL_SRC)/../houji-modules/mm-drivers)
override M := $(graphics_root)
graphics_symvers := $(mm_drivers_root)/hw_fence/Module.symvers \
    $(mm_drivers_root)/sync_fence/Module.symvers

.PHONY: modules modules_install
modules modules_install:
	+$(MAKE) -C $(KERNEL_SRC) KCFLAGS=-Wno-error=format M=$(M) \
	    CONFIG_ARCH_PINEAPPLE=y CONFIG_QCOM_KGSL=m \
	    KERNEL_SRC=$(KERNEL_SRC) KGSL_PATH=$(graphics_root) \
	    KBUILD_EXTRA_SYMBOLS="$(graphics_symvers)" $@
