# 深入理解嵌入式开发 —— 橙皮书

> 一份面向嵌入式开发者的完整知识体系文档：从系统架构、软硬功能、底层驱动到应用层设计。
> 主线平台：**STM32（ARM Cortex-M）+ FreeRTOS + 嵌入式 Linux 入门**，语言以 C 为主。

## 内容概览

全书共 **33 章 + 4 附录，161 个小节**，分为十个部分：

| 部分 | 内容 |
|------|------|
| 一 | 嵌入式系统基础（概述、架构、数模电） |
| 二 | 微控制器深入（STM32、中断、GPIO、定时器、ADC、DMA） |
| 三 | 通信接口（UART、SPI、I2C、CAN、USB/SDIO） |
| 四 | 嵌入式 C 语言与软件工程 |
| 五 | 开发环境与调试技术 |
| 六 | 底层驱动开发（方法论、HAL 库、传感器实战） |
| 七 | 实时操作系统 RTOS（理论 + FreeRTOS） |
| 八 | 嵌入式 Linux（基础、驱动、应用） |
| 九 | 应用层设计（架构、协议、低功耗与可靠性） |
| 十 | 综合实战项目（4 个完整项目） |

## 文档特点

- ✅ **体系完整**：从硬件基础到应用层设计，覆盖嵌入式开发全链路
- ✅ **多版本代码**：寄存器版 / 标准库版 / HAL 版并重对照
- ✅ **图文并茂**：ASCII 框图 + Mermaid 流程图/时序图/状态图 + 表格
- ✅ **有实例**：每节带代码实例，含 4 个完整综合项目
- ✅ **工程视角**：HardFault 定位、看门狗、Flash 磨损、IAP/OTA 等实战经验

## 目录结构

```
深入理解嵌入式开发-橙皮书/
├── README.md               # 本文件
├── 完整文档总目录.md         # 全书目录导航
├── 第1章~第33章/            # 各章节正文（小节级 Markdown）
├── 附录/                    # 术语/工具/FAQ/代码索引
├── cover.html               # 封面设计
├── 整合文档.ps1             # 合并全部章节为完整版
├── 生成PDF.ps1              # 渲染 PDF（需 pandoc + 浏览器）
├── make-cover.ps1           # 生成封面 PDF
└── 下载mermaid.ps1          # 下载本地 mermaid.min.js
```

## 快速开始

### 1. 阅读

- 按章节顺序阅读 `第1章~第33章/` 下的 Markdown 文件
- 或用 VS Code / Typora / GitHub 打开（Mermaid 图自动渲染）

### 2. 生成完整版（合并所有章节）

```powershell
powershell -ExecutionPolicy Bypass -File 整合文档.ps1
# 生成：深入理解嵌入式开发-橙皮书.complete.md
```

### 3. 生成 PDF（含 Mermaid 图渲染）

前置依赖：
- [pandoc](https://pandoc.org/)（`winget install --id JohnMacFarlane.Pandoc`）
- 系统自带 Edge 或 Chrome
- （可选，推荐）先运行 `下载mermaid.ps1` 下载本地 mermaid.min.js，离线可渲染

```powershell
powershell -ExecutionPolicy Bypass -File 生成PDF.ps1
# 生成：深入理解嵌入式开发-橙皮书.complete.pdf
```

### 4. 生成封面

```powershell
powershell -ExecutionPolicy Bypass -File make-cover.ps1
# 生成：cover.pdf
```

## 使用说明

- Markdown 渲染：推荐 VS Code（安装 Markdown Preview Mermaid 插件）、Typora 或 GitHub
- 封面可编辑：直接修改 `cover.html`，浏览器打开预览，重新运行 `make-cover.ps1` 生成 PDF
- 各脚本均为纯 ASCII 内容，Windows PowerShell 5.x 下可直接运行

## License

文档内容仅供学习交流使用，请勿用于商业用途。
