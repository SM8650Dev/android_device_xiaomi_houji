# Repo 依赖与 SM8650Dev 发布配置

完整仓库清单、命名、检出路径及来源见 [repositories.md](repositories.md)。
`houji.xml` 和三个 `lineage.dependencies` 已按该发布方案整理：自有代码统一使用
`SM8650Dev` 和 `lineage-23.2`，三个无需修改的直接上游依赖固定到已使用的提交。
各独立代码仓库经 `sm8650dev` remote 发布，保留原上游历史；新工作区使用该 XML
补充 LineageOS 主 manifest。manifest 仓库另有固定本次 houji 提交的 `houji-pinned.xml`。

依赖入口为 `device/xiaomi/houji/lineage.dependencies`，递归关联 common、vendor、
hardware 和 kernel；kernel 继续关联 DTS 以及所有当前使用的外置源码仓库，包含
触摸、OnePlus 多媒体、蓝牙和 SPU。所有依赖显式指定 revision，避免跟随默认分支。

## 发布与首次同步

先发布清单中的代码分支及 LFS 对象，再发布 manifest。
本地新增独立的 `sm8650dev` 发布 remote，原 origin、分支和 `.repo/local_manifests` 保留。
不要在本地源码差异及未发布提交尚未处理时，用 `repo sync --force-sync` 覆盖现有目录。

在一个已完成 LineageOS `lineage-23.2` 的 `repo init`、已安装 Git LFS 和配置 GitHub
SSH 密钥的新工作区中，可以这样使用：

```sh
# 以下临时目录用于获取 local manifest 补充仓库：
git clone --branch main git@github.com:SM8650Dev/android_manifest_houji.git /tmp/houji-manifest
mkdir -p .repo/local_manifests
cp /tmp/houji-manifest/houji.xml .repo/local_manifests/houji.xml
repo sync -c -j8
```

也可直接从已发布设备仓库获取本目录的 `houji.xml`。请确保同一路径没有在其他
manifest 中重复定义。XML 中 `ssh://git@github.com/SM8650Dev/<name>` 与
`git@github.com:SM8650Dev/<name>.git` 指向同一仓库；使用前者是 Repo remote 的
URL 写法。直接 GitHub 上游也经 SSH 获取；SPU 仍经 CodeLinaro HTTPS 获取。

## Roomservice

此版本原始 Lineage roomservice 会强制给 repository 添加 `LineageOS/`。
`vendor/lineage` 现有本地分支 `houji-lineage-23.2` 已有独立修复，支持完整 owner/repo
和明确 remote。本次不修改该范围外的项目。

新工作区若需要 roomservice 读取 `lineage.dependencies` 自动发现新增项目，先安装
上面的 XML（定义 `houji-github` 和 `houji-clo` remote），再应用已有补丁：

```sh
git -C vendor/lineage am "$PWD/device/xiaomi/houji/docs/dev/patches/0001-roomservice-qualified-repositories.patch"
python3 vendor/lineage/build/tools/roomservice.py lineage_houji true
```

已有完整 `houji.xml` 时，标准 `repo sync` 本身不依赖这个 roomservice 补丁。
`lineage.dependencies` 中 repository 必须是 owner/repo 或相对于 remote 的项目路径，
不能填完整 SSH URL；实际获取地址由其 remote 决定。
以后新增依赖时同步维护 dependencies、完整 XML 和仓库清单。
源码移植进度见 [bringup.md](bringup.md)。
