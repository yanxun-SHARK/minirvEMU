# minirvEMU

minirvEMU 是一个用 C 实现的 32 位 miniRV 指令模拟器。它从裸二进制镜像取指并解释执行，可通过终端输出串口字符，也可使用 AbstractMachine 的 native 图形后端显示 VGA 示例。

## 处理器与设备

| 项目 | 实现 |
| --- | --- |
| 指令 | `add`、`addi`、`jalr`、`lui`、`lw`、`lbu`、`sw`、`sb` |
| 复位状态 | PC 从 `0x00000000` 开始，32 个通用寄存器清零，`x0` 恒为零 |
| 内存 | 镜像加载到独立的 ROM 和 RAM 缓冲区，取指读 ROM，数据访存读写 RAM，字节序为小端 |
| 串口 | 向 `0x10000000` 执行 `sb` 或 `sw`，低 8 位输出到终端 |
| VGA | 向从 `0x20000000` 开始的显存区域执行 `sw`，每 4 字节对应一个像素，示例按 256 × 256 排列 |

这是用于教学和 VGA 演示的指令子集。解码器只覆盖上述指令所需的编码。模拟器会持续运行，退出时在终端按 `Ctrl+C`。

## 构建与运行

使用 Linux 或 WSL，准备 GCC、G++、GNU Make、SDL2 开发文件和一份可用的 [YSYX AbstractMachine](https://github.com/OSCPU/ysyx-workbench/tree/master/abstract-machine)。在项目根目录执行以下命令，把 `AM_HOME` 改成实际路径。

```bash
export AM_HOME=/path/to/ysyx-workbench/abstract-machine
make ARCH=native image
./build/minirvEMU-native.elf
```

也可运行 `make ARCH=native run` 完成构建并启动。模拟器优先加载 `bin/vga_custom.bin`，没有可读取的自定义镜像时加载仓库自带的 `bin/vga.bin`。在 WSL 下显示窗口需要可用的图形会话，例如 WSLg。

## 替换 VGA 图片

图片转换需要 Python 3 和 Pillow。以下示例使用仓库自带的图片，可将它换成自己的 JPG 或 PNG。

```bash
python3 -m venv .venv
. .venv/bin/activate
python -m pip install Pillow
python tools/img2bin.py tools/chengxi.jpg
./build/minirvEMU-native.elf
```

转换工具以 `bin/vga.bin` 为模板，从偏移 `0x4AF00` 写入 256 × 256 个像素，每个像素按 `B, G, R, 0` 存储，输出 `bin/vga_custom.bin`。默认保持长宽比并居中裁剪，`--stretch` 可拉伸，`-o PATH` 可指定输出路径。

## 源码导航

- [src/main.c](src/main.c) 加载镜像，运行取指、译码和执行循环并分发设备访问。
- [src/decode.c](src/decode.c) 提取操作码、寄存器编号和立即数，[src/ALU.c](src/ALU.c) 执行运算并更新 PC。
- [src/save.c](src/save.c) 实现 ROM 取指和 RAM 读写，[tools/img2bin.py](tools/img2bin.py) 生成自定义 VGA 镜像。
