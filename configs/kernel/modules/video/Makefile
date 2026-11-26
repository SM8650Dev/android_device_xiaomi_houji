# SPDX-License-Identifier: Apache-2.0
.DEFAULT_GOAL := modules
video_root := $(abspath $(KERNEL_SRC)/../houji-modules/oneplus-sm8650/vendor/qcom/opensource/video-driver)
mm_drivers_root := $(abspath $(KERNEL_SRC)/../houji-modules/mm-drivers)
mmrm_root := $(abspath $(KERNEL_SRC)/../houji-modules/mmrm-driver)
synx_root := $(abspath $(KERNEL_SRC)/../houji-modules/synx-kernel)
override M := $(video_root)
video_symvers := $(mm_drivers_root)/hw_fence/Module.symvers \
    $(mm_drivers_root)/sync_fence/Module.symvers \
    $(mmrm_root)/driver/Module.symvers \
    $(synx_root)/Module.symvers

# kbuild cannot reference objects outside the module directory. The vendor
# makefile uses symlinks, but their fixdep dependency paths break with long
# absolute paths, so copy the shared driver sources instead.
.PHONY: modules modules_install
modules modules_install:
	printf '#define VIDEO_COMPILE_TIME "houji"\n#define VIDEO_COMPILE_BY "inline"\n#define VIDEO_COMPILE_HOST "inline"\n' > $(video_root)/driver/vidc/inc/video_generated_h
	ln -sfn $(mm_drivers_root) $(video_root)/../mm-drivers
	ln -sfn $(synx_root) $(video_root)/../synx-kernel
	rm -rf $(video_root)/msm_video/driver
	cp -a $(video_root)/driver $(video_root)/msm_video/driver
	+$(MAKE) -C $(KERNEL_SRC) M=$(M) VIDEO_ROOT=$(video_root) \
	    CONFIG_ARCH_PINEAPPLE=y KCFLAGS=-Wno-error=format \
	    KBUILD_EXTRA_SYMBOLS="$(video_symvers)" $@; rc=$$?; \
	    rm -rf $(video_root)/msm_video/driver; exit $$rc
