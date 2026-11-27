# SPDX-License-Identifier: Apache-2.0
.DEFAULT_GOAL := modules
nfc_root := $(abspath $(KERNEL_SRC)/../houji-modules/oneplus-sm8650/vendor/nxp/opensource/driver)
securemsm_root := $(abspath $(KERNEL_SRC)/../houji-modules/securemsm-kernel)
override M := $(nfc_root)
nfc_cflags := -Wno-error=format \
    -I$(securemsm_root)/smcinvoke \
    -I$(securemsm_root)/linux \
    -I$(securemsm_root)/include/linux

.PHONY: modules modules_install
modules modules_install:
	+$(MAKE) -C $(KERNEL_SRC) M=$(M) NFC_ROOT=$(nfc_root) \
	    KCFLAGS="$(nfc_cflags)" \
	    KBUILD_EXTRA_SYMBOLS=$(securemsm_root)/Module.symvers $@
