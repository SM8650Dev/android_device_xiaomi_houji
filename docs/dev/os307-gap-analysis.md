# OS3.0.307 缺失模块分类与补齐方案

基线：国行 `OS3.0.307.0.WNCCNXM`（内核 6.1.138-android14-11）。
原始 basename 审计见 `out/houji-os30307-module-gap-audit.json`：110 个去重缺失名称。
该数字未套用时适用性结论，本文是修正后的真实缺口分类。

## A. 已在本轮源码构建验证（35 个）

来源 `kernel/xiaomi/houji-modules/oneplus-sm8650`（OnePlus sm8650 开源参考，
pinned 908af6b），均为 Qualcomm 官方 techpack 源码：

| 组 | 模块 | 状态 |
| --- | --- | --- |
| 音频框架（33） | q6/q6_notifier/q6_pdr/spf_core/gpr/audio_pkt/audio_prm/audpkt_ion/adsp_loader/machine/pinctrl_lpi/snd_event/stub/hdmi/mbhc/wcd_core/wcd9xxx/wcd938x/wcd938x_slave/wcd939x/wcd939x_slave/wsa883x/wsa884x/swr/swr_ctrl/swr_dmic/swr_haptics/lpass_cdc 及 5 个 macro `_dlkm.ko` | 编译通过，0 error |
| 视频 | msm_video.ko | 编译通过 |
| GPU | msm_kgsl.ko | 编译通过 |

wrapper：`device/xiaomi/houji/configs/kernel/modules/{audio,video,graphics}`，
已加入 `source.mk` 顺序（display 之后、dsp 之前）。
必要的源码适配（均在 kernel/xiaomi 范围内）：

- graphics: `kgsl_snapshot.c` `struct pid*` 按 `%d` 打印改为 `pid_nr()`
- video: `%s` 打印 u32、`struct msm_vidc_inst_cap` 按 `%d` 打印两处真实类型错误修复；
  其余位宽格式噪音用 `KCFLAGS=-Wno-error=format` 抑制（techpack 通例）
- video: 只构建 `msm_video/`（stock 无 video.ko）；共享 driver 源用拷贝代替符号链接
  （fixdep 对长路径符号链接依赖会截断报错）
- audio: 删除 Kbuild 中对公开源码不存在的 `oplus/config` 死引用（make 注释伪装的
  `#ifdef` 实际无效）；`gpr-lite.c` `%s` 打印 int 修复为 `%d`

待办：wcd937x/wcd937x_slave 在 audio-kernel 源码中存在，可追加
`CONFIG_SND_SOC_WCD937X=m` 覆盖；wcd9378 源码不存在。

## B. 前次审计已剔除、维持剔除（21 个）

volcano/crow 平台 10 项、替代外设 10 项、ipclite_test 1 项，依据见
[module-audit.md](module-audit.md)。OS3.0.307 沿用同一共享内核包，结论不变。
gzvm.ko 为联发科 GenieZone，维持剔除。

## C. 替代功放不适用于 houji（8 个）

stock dtbo 证实 houji 实际功放为 **cirrus,cs35l41 ×2**（含完整 cirrus,* 属性）。
以下为其他机型变体模块，houji 无匹配硬件：
aw882xx_dlkm、cs35l43_dlkm、fs19xx_dlkm、sia91xx_dlkm、sia91xx_tuning_dlkm、
tef668x_dlkm、tfa986x_dlkm、tlv320aic3x_dlkm。

cs35l41 本身需要驱动：候选是内核已有 mainline `SND_SOC_CS35L41_I2C`
（sound/soc/codecs/cs35l41*），绑定属性高度重合；machine 链接方式与
runtime 验证待做，属于已知风险项。

## D. 小米私有框架：无源码、建议排除（约 30 个）

bootinfo、swinfo、debug_ext、io_monitor、cpq、ufs_ffu、mpbe、mi_memory、
mi_mempool、mi_power、mi_schedule、mi_thermal_interface、mi_wmark、migt、
metis、mist、millet_*（6）、binder_gki、binder_prio、perf_helper、powersave、
proc_exit、rt_mod、lb、speed_touch、sla、minet、miwill、miicmpfilter、hardwareinfo。

事实核查：

1. **小米从未发布这些模块的源码**。MiCode 官方 issue（warhol，OS3.0.310）
   确认 28 个 GPL 模块无对应源码，与本列表高度重合。
2. **依赖链分析**（stock modules.dep）：stock 中 metis/mist/mi_schedule/miev/mpbe
   被 msm_drm、sched-walt、qcom_lpm、ufs_qcom、qti_battery_charger 等引用——
   但这是因为 stock 模块本身用小米内核 hook 编译。**源码构建的同名驱动不引用
   这些符号**，整个源码栈自洽，不产生新的反向依赖。
3. **逆向可行性**：stock .ko 保留 `.symtab` 和 `.BTF`（类型/结构体信息完整），
   理论上可以反编译重建。量级：bootinfo 20KB/数函数（可行但无功能价值）、
   swinfo 3 函数、mi_schedule 56 函数、metis **412 函数/617KB**（不现实，
   且是与 MIUI 用户态 perf 框架联动的闭源协议，重建内核侧也没有使用方）。
4. 功能影响：这些是 MIUI 性能/内存/遥测增强，**不影响硬件使能**。
   LineageOS 不要这些功能是惯例做法。boot 阶段 modules.load 缺失条目
   只会记录 modprobe 错误，不阻断启动。

结论：整体排除并文档化；不做逆向。如未来确需个别功能（如 millet 内存回收），
正确路径是参考 4.19/5.4 时代开源重建版（alioth 等）按 6.1 GKI vendor-hook
架构重写，而不是二进制反编译。

## E. 需要移植的硬件驱动（下一优先级）

| 模块 | 硬件 | 来源路径 |
| --- | --- | --- |
| synaptics_tcm2 | 触控（spi，dtbo 证实） | **已编译验证**：qcs8550 参考驱动（Qualcomm 开源，LineageOS 镜像 `android_kernel_ayn_qcs8550-modules`），本地 `houji-modules/reference-qcs8550`；完成 6.1 移植（spi_delay/unlocked_ioctl/remove void/fallthrough）+ SPI 总线通用入口补齐 + 上游多模块拆分（core/spi/touch 合成 `synaptics_tcm_ts.ko`，device/reflash/recovery/zeroflash/testing/diagnostics 各为独立 .ko，depmod 自动排序）；已加 wrapper `modules/touch` 并接入 `source.mk`。**待办**：与 `xiaomi_touch` 特性层对接（fod/手势/游戏模式），DT fod 参数解析 |
| xiaomi_touch | 触控特性抽象层 | LineageOS 开源重写版（gerrit 458368，sm8550 已合并），本地 `houji-modules/reference-sm8550` 已稀疏取回；移植粘合待做 |
| stm_nfc_i2c + stm_st54se_gpio | NFC | **维持剔除**：stock dtbo 二进制内无 st54/st21nfc 节点字符串（`out/houji-dtbo-validation.img` 全镜像扫描证实），源码 DT 亦无匹配；stock load list 属通用打包残留。houji 实际 NFC 通路待真机确认（见末尾真机清单） |
| msm-eva | CV DSP | eva-kernel 源码待定位（codelinaro）；**非相机核心路径**——msm-camera 栈不依赖 eva，影响仅限 CV 加速特性（人像分割等），缺失不阻塞相机基本功能 |
| fsa4480-i2c | Type-C 音频切换 | 内核已有 `drivers/usb/typec/mux/fsa4480.c`；`CONFIG_TYPEC_MUX_FSA4480=m` 已加入 houji_GKI.config 且 olddefconfig 合并验证通过（依赖 I2C/REGMAP_I2C 均=y） |
| wl2866d/wl28661d/tango32/xiaomi_wifi_gpio/gpu_dump_skip_cdev | 外设/杂项 | 内核树与所有参考树均无源码，属小米/第三方私有杂项；单项体积小，按受控 fallback 或功能缺失接受两条路处理，优先级低 |

cs35l41 已在 houji_GKI.config 启用 `CONFIG_SND_SOC_CS35L41_I2C=m`（mainline 驱动），
machine 链接与 runtime 验证待做。

## F. 内核已有但配置/形态不同（低风险启用）

fsa4480（TYPEC_MUX_FSA4480）、cs35l41（见 C）。注意 stock 的 ubwcp.ko、
mpam_arch/mpam_policy 在本树无对应可构建模块形式（ubwcp heap 是 bool 内建，
mpam.c 无 Makefile 引用），归类为不可用而不是简单启用。

## 6.1.25 vs 6.1.138 版本鸿沟

stock 模块针对 6.1.138 构建，本源码树为 6.1.25；受控 fallback 仅限已验证
CRC 的少数模块（miev/nxp-nci/spcom/spss_utils/btpower/bt_fm_slim）。
不能扩大 fallback 范围来"补齐"——CRC/KMI 不匹配必然加载失败。
唯一彻底解法是内核版本对齐（另立项目），或全部源码构建。


## 需真机验证的开放问题

以下结论无法仅靠源码/二进制分析敲定，需真机（stock OS3.0.307 或刷入测试包后）确认：

1. **NFC 实际通路**：st54 已实锤剔除（dtbo 无节点）。新证据：受控 fallback
   清单（OS3.0.305）中唯一的 NFC 模块是 `nxp-nci.ko`——主线驱动，内核树已有
   `drivers/nfc/nxp-nci/`。已在 houji_GKI.config 启用
   `CONFIG_NFC/CONFIG_NFC_NCI/CONFIG_NFC_NXP_NCI/CONFIG_NFC_NXP_NCI_I2C=m`。
   剩余问题：DT 节点是否在 base dtb（dtbo 只含 overlay，扫描不到不代表硬件
   不存在），需真机确认绑定：`ls /sys/bus/nfc/devices`、dmesg 中 nci 探针。
2. **触控 firmware 更新路径**：synaptics 开源驱动的 reflash/zeroflash 流程依赖
   固件镜像位置，需确认真机 boot 时 touch IC 是否需要 boot 阶段刷写。
3. **fod（屏下指纹）联动**：xiaomi_touch 框架已编译，但 synaptics 侧的
   xiaomi_touch_interface 回调（game mode/fod/gesture 的 TCM vendor 命令映射）
   尚未实现——基础触控不受影响，fod 解锁 UX 需要实机调试。
4. **cs35l41 machine 链接**：驱动已启用，ASoC machine driver 对 cs35l41 的
   codec 链接是否在 audio-kernel 的 machine_dlkm 中生效需运行时验证。
5. **stock 内核版本矛盾**：synaptics_tcm2.ko vermagic 显示 6.1.68 而此前报告
   stock 为 6.1.138——需在真机 `uname -r` 上最终确认（影响受控 fallback 评估）。


## load list 终态（数据驱动验证）

boot/vendor/recovery/system 四张清单已全部对照"实际构建产出的 442 个 .ko"逐条核销，
remaining entries 100% 有对应构建产物。最终移除的条目（均无源码且无替代）：
cpq、ufs_ffu、millet 全系、migt、mpam_arch/mpam_policy、binder_gki/binder_prio、
speed_touch、powersave、proc_exit、mi_wmark、mi_mempool、mi_thermal_interface、
perf_helper、lb、wl2866d/wl28661d、xiaomi_wifi_gpio、gpu_dump_skip_cdev、
hardwareinfo、sia91xx_tuning、typec_analog_acc、msm-eva、cs35l41_dlkm（走主线别名）、
ubwcp（内核 bool 非 tristate）。fsa4480 修正为主线模块名 fsa4480.ko。
若真机发现具体功能缺失，按此清单反向补源码即可。

## load list 更新记录（OS3.0.307 对齐）

- `modules.load.boot`/`recovery`：移除 mpbe、mi_power、miev、mi_memory、
  mi_schedule、metis、mist、rt_mod、bootinfo、swinfo、io_monitor、debug_ext
  （小米私有框架，源码栈无引用、官方未发布；保留内核树内的 hwid、dump_display）
- `modules.load.vendor`：移除 millet_core/pkg/hs/binder/sig/oem_cgroup、migt、
  wcd937x/wcd9378 系列（dtbo 实锤 houji 用 wcd939x+wsa884x+cs35l41）；
  `synaptics_tcm2.ko` 替换为上游拆分模块组（synaptics_tcm_ts + device/reflash/
  recovery/zeroflash/testing/diagnostics）
- stock 受控 fallback 清单（OS3.0.305）中 miev.ko 条目待复审：源码栈无引用者
  理论上可移除，但需确认无隐藏 modprobe 依赖后单独处理
- 整包端到端构建验证（含 modules_install 汇总、depmod 无未解析符号）仍为待办；
  单模块 install 流程已在触控组验证（install 到 extra/ 且 depmod 正常生成）
