# 构建与刷机准备（第一阶段，未验证）

> 状态：源码适配完成，**尚未编译、尚未真机验证**。本机（4 核 / 7.8GB / 137GB）编不了全量 ROM，以下步骤在云编译环境执行。

## 1. 云编译（foss.crave.io）

1. Adrian 注册 foss.crave.io 账号（免费，排队制）。**凭证不要发到聊天里**，按 crave 官方方式配置。
2. 把本项目 `device/meizu/m2468` 推到 Adrian 自己的 GitHub 仓库（分支建议 `pixelos-17`），并把 `local_manifests/m2468.xml` 里 `adrian` remote 的仓库名对齐。
3. 在 crave devspace 中初始化 PixelOS 源码：
   - `repo init -u https://github.com/PixelOS-AOSP/android_manifest -b seventeen-qpr2`
   - 若该分支没有 `vendor/custom/config/common_full_phone.mk`，改用 `-b seventeen` 并记录差异。
   - 放入 `local_manifests/m2468.xml` 到 `.repo/local_manifests/`，`repo sync`。
4. 构建：`source build/envsetup.sh && lunch custom_m2468-userdebug && mka bacon`（首版用 userdebug，方便抓日志；不要用 eng 当主力）。
5. 编译报错优先级排查：MeizuDoze 的 `org.lineageos.settings.resources` 依赖、IR HAL 缺失、overlay 资源冲突、SELinux neverallow。报错日志整段发给 Owen 改。

## 2. 刷机前备份清单（真机，Adrian 操作、Owen 陪跑）

- [ ] 确认当前系统版本与底包（记录 Flyme 版本号；blobs 提取自 Flyme 12.6.0.0A，与当前 12.7 的差异刷前再核对）
- [ ] 备份基带相关分区：`modemst1`、`modemst2`、`fsg`、`fsc`（dd 到电脑并校验大小/哈希，存两份）
- [ ] 备份 persist、boot、vendor_boot、dtbo、vbmeta 等关键分区镜像
- [ ] 准备救砖手段：原厂固件包 + fastboot 可用 + 数据线，确认能进 fastboot/recovery
- [ ] 全量数据备份（刷机清数据）；主力机测试前想好备用机
- [ ] 电量 > 60%

## 3. 已知风险与未验证项

- 未编译：makefile 引用路径只做了静态核对，soong 模块名（如 IR 服务）可能在 PixelOS 树里不存在或改名。
- 未开机验证：首版可能 bootloop，需 logcat / pstore / last_kmsg 迭代。
- 硬件未验证：指纹、相机（含前置合并模式）、灵动光环 AwLight、MeizuDoze 息屏、NFC、IR、充电控制（已移除 Lineage Health，充电控制 UI 丢失）。
- 基带风险：Adrian 此前刷 GSI 丢过 IMEI；本方案用专属设备树 + 原厂 blobs，理论上优于 GSI，但刷前备份不可省。
- 签名与 Play Integrity：非官方构建默认 test-keys，银行/支付类应用可能受限，后续再评估签名方案。
