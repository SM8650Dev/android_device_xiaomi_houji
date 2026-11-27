# SPDX-License-Identifier: Apache-2.0
.DEFAULT_GOAL := modules
eva_root := $(abspath $(KERNEL_SRC)/../houji-modules/oneplus-sm8650/vendor/qcom/opensource/eva-kernel)
dsp_root := $(abspath $(KERNEL_SRC)/../houji-modules/dsp-kernel)
synx_root := $(abspath $(KERNEL_SRC)/../houji-modules/synx-kernel)
mmrm_root := $(abspath $(KERNEL_SRC)/../houji-modules/mmrm-driver)
override M := $(eva_root)
eva_symvers := $(dsp_root)/Module.symvers \
    $(synx_root)/Module.symvers \
    $(mmrm_root)/driver/Module.symvers
eva_cflags := -Wno-error=format \
    -I$(dsp_root)/include/linux \
    -I$(synx_root)/msm/synx \
    -I$(synx_root)/include/uapi/synx/media \
    -I$(mmrm_root)/include

.PHONY: modules modules_install
modules modules_install:
	+$(MAKE) -C $(KERNEL_SRC) M=$(M) EVA_ROOT=$(eva_root) \
	    CONFIG_ARCH_PINEAPPLE=y KCFLAGS="$(eva_cflags)" \
	    KBUILD_EXTRA_SYMBOLS="$(eva_symvers)" $@
