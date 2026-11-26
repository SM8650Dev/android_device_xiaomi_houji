# SPDX-License-Identifier: Apache-2.0
.DEFAULT_GOAL := modules
audio_root := $(abspath $(KERNEL_SRC)/../houji-modules/oneplus-sm8650/vendor/qcom/opensource/audio-kernel)
mm_drivers_root := $(abspath $(KERNEL_SRC)/../houji-modules/mm-drivers)
display_root := $(abspath $(KERNEL_SRC)/../houji-modules/display)
override M := $(audio_root)
audio_symvers := $(mm_drivers_root)/msm_ext_display/Module.symvers \
    $(display_root)/Module.symvers

.PHONY: modules modules_install
modules modules_install:
	+$(MAKE) -C $(KERNEL_SRC) M=$(M) AUDIO_ROOT=$(audio_root) MODNAME=audio_dlkm \
	    BOARD_PLATFORM=pineapple CONFIG_ARCH_PINEAPPLE=y CONFIG_SND_SOC_PINEAPPLE=m \
	    KCFLAGS=-Wno-error=format \
	    KBUILD_EXTRA_SYMBOLS="$(audio_symvers)" $@
