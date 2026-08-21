# 附录 B 常用工具与资料清单

> 本附录汇总嵌入式开发常用的工具、软件、资料，按用途分类。

## 1. 开发环境（IDE）

| 工具 | 用途 | 说明 |
|------|------|------|
| Keil MDK | STM32 开发 | 经典，资料最多 |
| STM32CubeIDE | STM32 开发 | 官方免费，集成 CubeMX |
| IAR EWARM | 商业开发 | 编译效率高 |
| VS Code | 通用编辑器 | 配 gcc + CMake |
| STM32CubeMX | 图形化配置 | 生成 HAL 代码 |

## 2. 工具链与构建

| 工具 | 用途 |
|------|------|
| arm-none-eabi-gcc | MCU 交叉编译 |
| arm-linux-gnueabihf-gcc | Linux 交叉编译 |
| GNU Make | 构建工具 |
| CMake | 跨平台构建 |
| OpenOCD | 开源调试烧录 |

## 3. 调试与烧录

| 工具 | 用途 |
|------|------|
| ST-Link | STM32 调试器 |
| J-Link | 专业调试器 |
| DAP-Link | 开源调试器 |
| FlyMcu / mcuisp | 串口 ISP 烧录 |
| STM32CubeProgrammer | ST 官方烧录 |
| OpenOCD | 命令行烧录 |

## 4. 硬件仪器

| 仪器 | 用途 |
|------|------|
| 逻辑分析仪（PulseView） | 数字时序/协议解码 |
| 示波器 | 模拟波形/电平 |
| 万用表 | 电压/电阻/通断 |
| USB 转 TTL 模块 | 串口调试 |

## 5. 串口与网络工具

| 工具 | 用途 |
|------|------|
| SSCOM / XCOM | 串口调试助手 |
| MobaXterm / PuTTY | 串口/SSH 终端 |
| Wireshark | 网络抓包 |
| Mosquitto | MQTT Broker |
| EMQX | MQTT Broker（云端） |
| Modbus Poll | Modbus 调试 |

## 6. 开发板与硬件

| 硬件 | 用途 |
|------|------|
| STM32F103C8T6 蓝板 | 入门最小系统 |
| 正点原子/野火开发板 | 系统学习 |
| Nucleo 官方板 | 规范开发 |
| STM32F407 开发板 | 高性能进阶 |
| i.MX6ULL 开发板 | Linux 学习 |
| 树莓派 | Linux 快速验证 |

## 7. 资料与文档

| 资料 | 来源 |
|------|------|
| STM32 参考手册 | ST 官网 |
| STM32 数据手册 | ST 官网 |
| ARM Cortex-M 手册 | ARM 官网 |
| FreeRTOS 官方文档 | freertos.org |
| RT-Thread 文档 | rt-thread.org |
| Linux 内核文档 | kernel.org |

## 8. 代码与库

| 资源 | 说明 |
|------|------|
| STM32 HAL/LL 库 | ST 官方驱动 |
| FreeRTOS 源码 | 开源 RTOS |
| FatFS | 文件系统 |
| lwIP | 网络协议栈 |
| MQTT client（paho） | MQTT 客户端库 |

## 9. 学习网站

| 网站 | 内容 |
|------|------|
| 正点原子/野火论坛 | 中文教程 |
| CSDN/博客园 | 技术文章 |
| GitHub | 开源项目 |
| Stack Overflow | 英文问答 |
| ST 官方社区 | 官方支持 |
