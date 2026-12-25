# 魅族 21 Note（m2468）PixelOS 定制 ROM

为 Adrian 的魅族 21 Note 定制的 PixelOS 17，非官方构建。

## 现在做到哪了

- ✅ 第一阶段（2026-12-25）：基于 M2468-Dev 的 LineageOS 设备树完成 PixelOS 源码适配，灵动光环 AwLight 保留，LineageOS 专属件已逐项评估处理（见 ADAPTATION_LOG.md）。
- ⏳ 还没编译、没刷机验证。我的云电脑编不动全量 ROM，下一步走 foss.crave.io 云编译。

## 目录

- `device/meizu/m2468/` — 适配后的设备树（刷机包的源码核心）
- `local_manifests/m2468.xml` — 云编译时拉齐 kernel/hardware/vendor 的清单
- `docs/BUILD_AND_FLASH.md` — 构建步骤、刷机前备份清单、已知风险
- `ADAPTATION_LOG.md` — 每项改动和依据
- `upstream/` — 原始克隆对照（不改动）

## 下一步需要 Adrian 做的

1. 注册 foss.crave.io 账号（免费排队制；凭证不要发聊天里）。
2. 确认把 `device/meizu/m2468` 推到你的 GitHub 哪个仓库（云编译要拉）。
3. 真机刷机前：确认当前 Flyme 版本、按备份清单备份 modemst1/2、fsg、fsc 等分区、准备救砖包和备用机。

## 提醒

第一版大概率有问题（不开机/指纹/相机），需要刷机抓日志迭代几轮。刷机清数据、基带分区备份不可省——你上次 GSI 丢 IMEI 的教训别重演。
