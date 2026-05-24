# ClimateMonitor 🌡️🌲

**STM32F103C8-based climate monitoring station — BME280 temperature, humidity & pressure sensor with SD card data logging.**

> A complete CubeMX-generated STM32 project with real-time sensor readout and SWD live monitoring.

---

## Hardware

| Component | Detail |
|:---|:---|
| **MCU** | STM32F103C8 (Blue Pill) — 72 MHz ARM Cortex-M3 |
| **Sensor** | Bosch BME280 — Temperature (±0.5°C), Humidity (±3%), Pressure (±1 hPa) |
| **Interface** | I2C (BME280 addr 0x77) + SPI (SD card) |
| **Storage** | MicroSD card via FATFS (SPI mode) |
| **Debug** | ST-LINK SWD — live memory read at 0x20000090 |
| **Indicator** | PC13 onboard LED (short blink on each reading) |

---

## Features

- ✅ **BME280 initialization with auto-retry** — recovers from sensor power-up delays
- ✅ **Oversampling configuration** — 2× temp, 16× pressure, 1× humidity for stable readings
- ✅ **IIR filter** — filter coefficient 16 for noise reduction
- ✅ **SD card data logging** — FATFS with SPI SD card interface
- ✅ **UART text output** — formatted as `23.5C  45.2%  101325Pa` every 2 seconds
- ✅ **SWD live monitoring** — read sensor data from SRAM via ST-LINK
- ✅ **Redundant init logic** — sensor re-init if chip ID mismatch detected
- ✅ **Error indication** — LED fast blink on critical errors

---

## Project Structure

```
ClimateMonitor/
├── Core/                         # User application code
│   ├── Inc/                      #   Headers
│   │   ├── main.h                #     Main header + pin defines
│   │   ├── bme280.h / .c         #     BME280 sensor driver
│   │   ├── fatfs_sd.h / .c       #     SD card SPI driver
│   │   ├── gpio.h / .c           #     GPIO initialization
│   │   ├── i2c.h / .c            #     I2C1 initialization
│   │   └── spi.h / .c            #     SPI1 initialization
│   └── Src/                      #   Source
│       ├── main.c                #     Main loop + BME280 logic
│       ├── stm32f1xx_it.c        #     Interrupt handlers
│       ├── stm32f1xx_hal_msp.c   #     HAL MSP configuration
│       └── system_stm32f1xx.c    #     System init
├── Drivers/                      # STM32 HAL + CMSIS
├── FATFS/                        # FATFS application layer
├── MDK-ARM/                      # Keil uVision project files
│   ├── ClimateMonitor.uvprojx    #   Project file
│   ├── ClimateMonitor.uvoptx     #   Options
│   └── startup_stm32f103xb.s     #   Startup code
├── Middlewares/                   # FatFs library source
├── ClimateMonitor.ioc            # CubeMX project file
├── .mxproject                    # CubeMX metadata
├── monitor.bat                   # Live monitoring (CMD)
├── monitor.ps1                   # Live monitoring (PowerShell)
└── read_sensor.bat               # One-shot sensor read
```

---

## Getting Started

### Prerequisites

- **STM32CubeMX** — regenerate code from `ClimateMonitor.ioc`
- **Keil MDK-ARM** (or any ARM toolchain) — compile and flash
- **ST-LINK programmer** — SWD debugger
- **BME280 breakout board** — connect to I2C1 (PB6 SCL, PB7 SDA)
- **MicroSD card module** — connect to SPI1 (PA5 SCK, PA6 MISO, PA7 MOSI, PA4 CS)

### Pin Map

| Pin | Function | Connected to |
|:---|:---|:---|
| PB6 | I2C1_SCL | BME280 SCL |
| PB7 | I2C1_SDA | BME280 SDA |
| PA5 | SPI1_SCK | SD CS CK |
| PA6 | SPI1_MISO | SD DO |
| PA7 | SPI1_MOSI | SD DI |
| PA4 | GPIO_OUT | SD CS |
| PC13 | GPIO_OUT | Onboard LED |

### Build & Flash

1. Open `MDK-ARM/ClimateMonitor.uvprojx` in Keil MDK
2. Build (F7)
3. Flash (F8) via ST-LINK
4. Sensor data outputs via UART at 2-second intervals

### Live Monitoring (SWD)

```bash
# CMD — real-time readout via ST-LINK
monitor.bat

# PowerShell — prettier output
monitor.ps1

# One-shot read
read_sensor.bat
```

Data is stored in SRAM at `0x20000090` as a formatted string:
```
23.5C  45.2%  101325Pa
```

---

## Data Output Format

Each reading cycle outputs via UART:
```
{temp:.1f}C  {hum:.1f}%  {press:.0f}Pa
```

Example:
```
23.5C  45.2%  101325Pa
23.6C  44.9%  101310Pa
23.4C  45.5%  101340Pa
```

The same string is stored in SRAM at `0x20000090` for SWD monitoring and logged to SD card via FATFS.

---

## License

MIT
