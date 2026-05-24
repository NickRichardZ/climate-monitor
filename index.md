---
title: ClimateMonitor - STM32 BME280 Weather Station
---

# ClimateMonitor 🌡️🌲

**STM32F103C8 气候监测站** — BME280 温湿度气压传感器 + SD 卡记录

[📖 完整 README →](README.md)

---

### 硬件

| 部件 | 型号 |
|:---|:---|
| MCU | STM32F103C8 (Blue Pill) |
| 传感器 | Bosch BME280 (I2C) |
| 存储 | MicroSD (SPI + FATFS) |
| 调试 | ST-LINK SWD |

### 功能

- 每 2 秒读取温度/湿度/气压
- SD 卡数据记录
- UART 文本输出
- SWD 实时监测（`monitor.ps1`）
- 传感器自动重连

### 快速构建

```
Keil MDK → 打开 .uvprojx → 编译(F7) → 烧录(F8) → 串口查看数据
```

---

*STM32 HAL · CubeMX · Keil MDK-ARM · FatFs*
