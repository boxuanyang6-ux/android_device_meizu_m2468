# 适配记录（2026-12-25，第一阶段）

基线：M2468-Dev/android_device_meizu_m2468（lineage-24.0）+ android_hardware_meizu（lineage-24.0）。
范例：16Back233/device_meizu_m2461（魅族 21，PixelOS 17）。upstream/ 原始克隆未改动，适配副本在 device/meizu/m2468。

## 关键改动与依据

| 改动 | 依据 |
|---|---|
| 产品文件 `lineage_m2468.mk` → `custom_m2468.mk`，继承 `vendor/custom/config/common_full_phone.mk`，`CUSTOM_BUILD := m2468` | m2461 树 custom_m2461.mk 原文（PixelOS 现行写法是 vendor/custom，不是旧的 vendor/aosp） |
| AndroidProducts.mk 增加 user/userdebug/eng lunch choices | 同 m2461 树 |
| 保留原厂 fingerprint/build desc overrides | LineageOS 树原值（Flyme 12.6 基线），刷前与真机底包再核对 |
| 删除 `lineage.dependencies` | PixelOS 不读此文件，依赖改由 local_manifests/m2468.xml 声明 |
| device.mk 移除 Lineage Health（soong config + vendor.lineage.health-service.default） | 该 HAL 与配置仅 LineageOS 有；代价：充电控制/旁路充电 UI 丢失 |
| device.mk 移除 android.hardware.ir-service.lineage，留 TODO | PixelOS 无此模块；m2461 树未带 IR 服务可对照，构建时查 PixelOS 树内 IR 服务名再补，暂 IR 无 HAL |
| BoardConfig.mk 内核 cmdline `$(LINEAGE_VERSION)` → 字面量 custom_m2468 | PixelOS 无 LINEAGE_VERSION 变量 |
| BoardConfig.mk 移除 `include vendor/lineage/config/BoardConfigReservedSize.mk` | PixelOS 无此文件；product reserved size 原已为 false，system/vendor 预留构建时核对 |

## LineageOS 专属依赖评估

- **AwLight（灵动光环）**：hardware/meizu/packages/AwLight 除 SPDX 头外无 Lineage 依赖，device.mk 的 `meizu_awlight aw2016` soong config 与 AwLight 包**原样保留**。未验证：PixelOS Settings/QS 磁贴入口兼容性。
- **MeizuDoze**：依赖 `org.lineageos.settings.resources`、包名 org.lineageos.settings.doze、DOZE_SETTINGS intent。**暂保留**（息屏是核心体验），列为编译首要嫌疑：若 PixelOS 无该 resources 库，方案是给 Doze 做本地 resources 副本或暂时摘除。
- **传感器类型字符串** org.lineageos.sensor.double_tap/single_tap/udfps：由 hardware/meizu sensors wrapper 注册，framework overlay 只是字符串匹配，**保留**。
- **overlay**：10 个 RRO（Framework/SystemUI/Settings/Telephony/Wifi/Nfc 等）除上述传感器字符串外无 Lineage 引用；与 PixelOS 自带 overlay 的资源冲突只能编译时暴露，已列入排查清单。

## 与 m2461 范例的差异处理

- m2461 用原厂预编译 vendor/odm/dlkm 镜像（BOARD_PREBUILT_*IMAGE）且保留原厂 vendor_boot（PRODUCT_BUILD_VENDOR_BOOT_IMAGE=false）；m2468 的 LineageOS 树是 blobs 构建 vendor 的完整方案，**不照搬预编译路线**，保留 m2468 原有分区/内核模块配置。
- m2461 带 bring-up 用的 adb_keys 预授权与 persist.sys.usb.config=adb，**未引入**（安全与可分享性）；首版 userdebug 靠正常 adb 授权抓日志。
- m2461 无 IR/Health/Doze/AwLight 对应项可对照，上述处理为独立判断，已标注 TODO。

## 未解决 / 未验证

- 未编译、未开机、硬件全未验证（见 docs/BUILD_AND_FLASH.md 第 3 节）。
- PixelOS 分支 seventeen-qpr2 与 seventeen 哪个含 vendor/custom 配置，需云端 sync 时确认。
- vendor blobs 为 Flyme 12.6.0.0A 提取，真机 12.7 底包兼容性未验证。
