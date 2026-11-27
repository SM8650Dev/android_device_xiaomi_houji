# houji 仓库发布清单

发布组织为 **SM8650Dev**，代码分支为 `lineage-23.2`，manifest 分支为 `main`。
各代码仓库通过独立的 `sm8650dev` remote 发布，原有 origin / upstream 和本地分支
继续保留；源码目录映射由 XML 管理。当前开发工作区的 `.repo/local_manifests` 未改动。

完整工程共 **22 个组织仓库**：17 个内核相关、2 个 device、2 个 vendor，以及
1 个 manifest。已有个人仓库可迁移并按下表改名，其余分别 fork / 发布；22 是目标总数，
不是全部需要从零新建的数量。仅发布内核源码时，对应前 17 个仓库；构建完整 ROM
还需要 device、vendor 和其余 LineageOS 工程。vendor 仓库包含专有二进制，单独列出。

所有代码仓库的目标发布分支统一为 `lineage-23.2`；manifest 仓库为 `main`。
本地现有的 `shennong-u-oss`、`houji-port` 等分支暂时保留。

## 组织仓库与检出路径

| # | SSH 地址 | Android 源码树内路径 | 用途 |
| --- | --- | --- | --- |
| 1 | `git@github.com:SM8650Dev/android_kernel_xiaomi_houji.git` | `kernel/xiaomi/houji` | 内核主体 |
| 2 | `git@github.com:SM8650Dev/android_kernel_xiaomi_houji-devicetrees.git` | `kernel/xiaomi/houji-devicetrees` | 主 DTS |
| 3 | `git@github.com:SM8650Dev/android_kernel_xiaomi_houji-camera.git` | `kernel/xiaomi/houji-modules/camera` | 相机驱动 |
| 4 | `git@github.com:SM8650Dev/android_kernel_xiaomi_houji-camera-devicetree.git` | `kernel/xiaomi/houji-modules/camera-devicetree` | 相机 DTS |
| 5 | `git@github.com:SM8650Dev/android_kernel_xiaomi_houji-display.git` | `kernel/xiaomi/houji-modules/display` | 显示驱动及面板适配 |
| 6 | `git@github.com:SM8650Dev/android_kernel_xiaomi_houji-wlan.git` | `kernel/xiaomi/houji-modules/wlan` | WLAN 驱动 |
| 7 | `git@github.com:SM8650Dev/android_kernel_xiaomi_houji-securemsm-kernel.git` | `kernel/xiaomi/houji-modules/securemsm-kernel` | 安全通信 |
| 8 | `git@github.com:SM8650Dev/android_kernel_xiaomi_houji-dataipa.git` | `kernel/xiaomi/houji-modules/dataipa` | IPA 数据通路 |
| 9 | `git@github.com:SM8650Dev/android_kernel_xiaomi_houji-datarmnet.git` | `kernel/xiaomi/houji-modules/datarmnet` | RMNET |
| 10 | `git@github.com:SM8650Dev/android_kernel_xiaomi_houji-datarmnet-ext.git` | `kernel/xiaomi/houji-modules/datarmnet-ext` | RMNET 扩展 |
| 11 | `git@github.com:SM8650Dev/android_kernel_xiaomi_houji-mm-drivers.git` | `kernel/xiaomi/houji-modules/mm-drivers` | 多媒体公共驱动 |
| 12 | `git@github.com:SM8650Dev/android_kernel_xiaomi_houji-mmrm-driver.git` | `kernel/xiaomi/houji-modules/mmrm-driver` | 多媒体资源管理 |
| 13 | `git@github.com:SM8650Dev/android_kernel_xiaomi_houji-synx-kernel.git` | `kernel/xiaomi/houji-modules/synx-kernel` | 同步驱动 |
| 14 | `git@github.com:SM8650Dev/android_kernel_xiaomi_houji-dsp-kernel.git` | `kernel/xiaomi/houji-modules/dsp-kernel` | DSP 驱动 |
| 15 | `git@github.com:SM8650Dev/android_kernel_xiaomi_houji-bt-kernel.git` | `kernel/xiaomi/houji-modules/bt-kernel` | 蓝牙驱动 |
| 16 | `git@github.com:SM8650Dev/android_kernel_xiaomi_houji-touch.git` | `kernel/xiaomi/houji-modules/houji-touch` | TCM2 / Xiaomi THP 触摸 |
| 17 | `git@github.com:SM8650Dev/android_kernel_xiaomi_houji-multimedia.git` | `kernel/xiaomi/houji-modules/oneplus-sm8650` | 音频、GPU、视频及 GPU DTS |
| 18 | `git@github.com:SM8650Dev/android_device_xiaomi_houji.git` | `device/xiaomi/houji` | houji 产品配置及模块构建封装 |
| 19 | `git@github.com:SM8650Dev/android_device_xiaomi_sm8650-common.git` | `device/xiaomi/sm8650-common` | SM8650 公共设备配置 |
| 20 | `git@github.com:SM8650Dev/android_vendor_xiaomi_houji.git` | `vendor/xiaomi/houji` | houji 专有文件及配套 DTB/DTBO |
| 21 | `git@github.com:SM8650Dev/android_vendor_xiaomi_sm8650-common.git` | `vendor/xiaomi/sm8650-common` | SM8650 公共专有文件 |
| 22 | `git@github.com:SM8650Dev/android_manifest_houji.git` | 独立清单仓库；提供 `houji.xml` | 在 LineageOS 主 manifest 上补充 houji 项目 |

`houji-modules` 只是多个独立 Git 仓库的父目录，**无需再建一个
`android_kernel_xiaomi_houji-modules` 总源码仓库**。这里的 `touch` 仍保留它原有
Git 仓库的完整目录布局，不把子目录重新导入成无历史的新仓库；`oneplus-sm8650`
同时提供音频、GPU、视频和 GPU DTS，不再拆成四份。
发布仓库名为 `android_kernel_xiaomi_houji-multimedia`。`oneplus-sm8650` 是现有
检出目录名和来源标记，manifest 的 path 映射使它无需与 GitHub 仓库同名；原始
OnePlusOSS 上游及 Git 历史继续保留。

## 不需要新建组织仓库的直接上游依赖

这三项当前没有本地源码补丁，由清单固定到已使用的提交：

| 检出路径 | 上游地址 | 固定提交 |
| --- | --- | --- |
| `kernel/xiaomi/houji-modules/display-devicetree` | `https://github.com/MiCode/vendor_qcom_proprietary_display-devicetree.git` | `fade75a43279e91a83060a68612d872ab2dcc086` |
| `kernel/xiaomi/houji-modules/spu-kernel` | `https://git.codelinaro.org/clo/la/platform/vendor/qcom/opensource/spu-kernel.git` | `8209e34e04c393339b8ca49f8f9b9feae3f0908d` |
| `hardware/xiaomi` | `https://github.com/lolipuru/android_hardware_xiaomi.git` | `69ec6aee6584f5e2937669b5bbfee2853a2bdf59` |

`reference-qcs8550`、`reference-sm8550`、旧 `touch-drivers` 和旧 `xiaomi-touch`
没有被当前模块构建选用，不列为必须发布的项目。

## 来源与现有分支

以下是整理清单前的来源和本地状态，供迁移及补全上游历史时核对；不是最终发布锁定清单。
整理之后新增的依赖配置提交，应随对应仓库一同发布。

| 本地路径 | 原上游（若已有个人 origin 则另列） | 当前本地分支 | 整理前 HEAD | 浅克隆 |
| --- | --- | --- | --- | --- |
| `kernel/xiaomi/houji` | `https://github.com/MiCode/Xiaomi_Kernel_OpenSource.git；origin: git@github.com:nian0114/android_kernel_xiaomi_sm8650.git` | `shennong-u-oss` | `3ce0ef652f96639909fad51383680e82bc3c5c0f` | 否 |
| `kernel/xiaomi/houji-devicetrees` | `https://github.com/MiCode/kernel_devicetree.git` | `shennong-u-oss` | `21b686ad96050799a38d22a42e7fa6d768189cdf` | 是 |
| `kernel/xiaomi/houji-modules/camera` | `https://github.com/MiCode/vendor_qcom_opensource_camera-kernel.git` | `shennong-u-oss` | `8bc77cef0cc5835826b6c959ec1c42a7b40eeb9e` | 是 |
| `kernel/xiaomi/houji-modules/camera-devicetree` | `https://github.com/MiCode/vendor_qcom_proprietary_camera-devicetree.git` | `houji-port` | `a659ac0f7627ff900fc12a86321fb1e368e1b444` | 是 |
| `kernel/xiaomi/houji-modules/display` | `https://github.com/MiCode/vendor_opensource_display-drivers.git` | `shennong-u-oss` | `e2502335231dfce169bd76d3e3a9215e2047e0a5` | 否 |
| `kernel/xiaomi/houji-modules/wlan` | `https://github.com/MiCode/vendor_qcom_opensource_wlan.git` | `shennong-u-oss` | `19082ed19706eb3a09474d6545802b4eb83f0613` | 是 |
| `kernel/xiaomi/houji-modules/securemsm-kernel` | `https://git.codelinaro.org/clo/la/platform/vendor/qcom/opensource/securemsm-kernel.git` | `houji-port` | `9e59bd33d930b0e54311669395e82edb33b882b5` | 是 |
| `kernel/xiaomi/houji-modules/dataipa` | `https://git.codelinaro.org/clo/la/platform/vendor/opensource/dataipa.git` | `houji-port` | `1ba0b3eaa5cd3eff54379bce5706cf9b2a8688d9` | 是 |
| `kernel/xiaomi/houji-modules/datarmnet` | `https://git.codelinaro.org/clo/la/platform/vendor/qcom/opensource/datarmnet.git` | `houji-port` | `e474af33b721f3ede78e864280bed7e68d68bc89` | 是 |
| `kernel/xiaomi/houji-modules/datarmnet-ext` | `https://git.codelinaro.org/clo/la/platform/vendor/qcom/opensource/datarmnet-ext.git` | `houji-port` | `9fbc4e161c4aaf8061dd50725f7bd8bec56dcbc5` | 是 |
| `kernel/xiaomi/houji-modules/mm-drivers` | `https://github.com/CodeLinaro-mirror/la_platform_vendor_opensource_mm-drivers.git` | `houji-port` | `0fe0de65b077ff4323875590bdb2682d432dd753` | 是 |
| `kernel/xiaomi/houji-modules/mmrm-driver` | `https://github.com/CodeLinaro-mirror/la_platform_vendor_opensource_mmrm-driver.git` | `houji-port` | `81c87bf166c84a80f11a5295ebf6b8d157f78bda` | 是 |
| `kernel/xiaomi/houji-modules/synx-kernel` | `https://github.com/CodeLinaro-mirror/la_platform_vendor_opensource_synx-kernel.git` | `houji-port` | `c666244cc8309eff321ff83220c14bc5f3b67d72` | 是 |
| `kernel/xiaomi/houji-modules/dsp-kernel` | `https://github.com/CodeLinaro-mirror/la_platform_vendor_qcom_opensource_dsp-kernel.git` | `houji-port` | `5035fd89e5750335adda86f922c9e4a5558b55c1` | 是 |
| `kernel/xiaomi/houji-modules/bt-kernel` | `https://git.codelinaro.org/clo/la/platform/vendor/qcom-opensource/bt-kernel.git` | `bt-kernel.lnx.1.0.2.r1-rel` | `efe99857ec72c3ba94866fcf97091beb9c3384a5` | 是 |
| `kernel/xiaomi/houji-modules/houji-touch` | `https://github.com/onelots/android_kernel_xiaomi_sm8650-modules.git` | `lineage-24.0` | `ee7ca515dd84bb695189c6c92ca47ba1085470ae` | 是 |
| `kernel/xiaomi/houji-modules/oneplus-sm8650` | `https://github.com/OnePlusOSS/android_kernel_modules_and_devicetree_oneplus_sm8650.git` | `oneplus/sm8650_u_14.0.0_oneplus12` | `09812ee73dfb0c7c6683de804436998a89ed0fbf` | 是 |
| `device/xiaomi/houji` | `https://github.com/lolipuru/android_device_xiaomi_houji.git；origin: git@github.com:nian0114/android_device_xiaomi_houji.git` | `lineage-23.2` | `8e91364cec632058a4bfb1897aef206bca82528d` | 否 |
| `device/xiaomi/sm8650-common` | `https://github.com/lolipuru/device_xiaomi_sm8650-common.git；origin: git@github.com:nian0114/device_xiaomi_sm8650-common.git` | `lineage-23.2` | `db264b4226242d40477154d93f0fbb9a7cc5a7cc` | 否 |
| `vendor/xiaomi/houji` | `git@github.com:nian0114/android_vendor_xiaomi_houji.git` | `lineage-23.2` | `99e7410e3f78cbb5b192d93f7f8f1466c379b48d` | 否 |
| `vendor/xiaomi/sm8650-common` | `git@github.com:nian0114/android_vendor_xiaomi_sm8650-common.git` | `lineage-23.2` | `8f6c507d1f96aa2f7e865fd22a36e1bf4e5ad0be` | 否 |

## 保留历史与后续 cherry-pick

每个组织仓库从对应的现有 Git 仓库继续发布，保留提交身份和父子关系；不要复制目录后
重新 `git init`，也不要把多个仓库 squash 成一次初始提交。更改仓库名称、remote 或
分支名称不会改变原提交 SHA，后续仍可从相应上游 fetch 并 cherry-pick。
不过上游补丁与当前源码是否冲突，仍取决于两边的代码差异。

上表记录的是整理前的浅克隆状态。2026-11-27 发布准备已从原上游补全所有组织代码
仓库的浅克隆历史，触摸和多媒体仓库同时补齐原有 partial clone 对象后发布。
以后接手新的浅克隆时，应先用 `git fetch --unshallow <上游remote>` 补全相关历史；
单纯换个 remote 不等于保留全部上游历史。原上游 remote 与 `sm8650dev` 发布 remote
分别保留，不重写现有提交。

例如在 display 仓库中，完成历史及工作区检查后：

```sh
git remote add sm8650dev git@github.com:SM8650Dev/android_kernel_xiaomi_houji-display.git
git push sm8650dev HEAD:refs/heads/lineage-23.2
# upstream 的具体分支按来源选择：
git fetch origin shennong-u-oss
git cherry-pick <上游提交SHA>
```

已有 sm8650dev remote 时应检查其地址，无需重复 add。
不要直接 `push --mirror`，以免把远端引用、临时分支及无关 refs 一并覆盖。

## 本次发布对工作区差异的处理

- 蓝牙 `slimbus/btfm_slim_codec.c` 的 `fallthrough;` 修复已单独提交为 `4b9b1f4`，
  随 `bt-kernel` 发布，用来通过源码模块构建中的编译器检查。
- `oneplus-sm8650` 的视频驱动 `msm_video/driver` 中有 97 项删除，属于构建副本
  清理，对应的原始 `driver/` 文件仍存在；构建封装会按需重新复制并清理。
  这些删除、生成的版本头和编译产物变化均不作为源码补丁提交。
- vendor 项目的 Git LFS 对象也必须随发布上传；只推 Git 指针无法还原构建所需文件。

当前配置仍使用同一国行版本的预编译 DTB/DTBO，`HOUJI_BUILD_DT_FROM_SOURCE`
默认为 false；列出 DTS 仓库不代表源码 DTS 的启动问题已经全部解决。
部分模块及配套文件仍来自 vendor，17 个内核相关仓库不代表已经实现全部驱动源码化。

## manifest 仓库的内容和使用

`android_manifest_houji` 是 **local manifest 补充仓库**，建议在 `main` 分支根目录
放置本目录的 `houji.xml`，并附 README 说明 LineageOS 分支与同步方法。
它不替代 LineageOS 主 manifest，也不作为普通 project 检出到 `.repo` 内。
完整同步、roomservice 补丁和依赖维护方式见 [dependencies.md](dependencies.md)。

发布顺序为代码历史和 LFS 对象、`lineage-23.2` 分支、最后 manifest。
manifest 仓库还提供 `houji-pinned.xml`，固定本次发布的 24 个 houji 项目提交；
这不会锁定其他 LineageOS 工程。新工作区同步后，可另用 `repo manifest -r`
保存全工程提交锁定清单，便于复现正式版本。
