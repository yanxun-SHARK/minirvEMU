#!/usr/bin/env python3
"""
图片转 .bin 工具 —— 用于 minirvEMU 模拟器

将任意照片/图片转换为与 vga.bin 兼容的图像数据格式。

两种工作模式：
  - 普通模式：生成纯图像 bin（262144 字节 = 256×256×4），可另作他用
  - --inplace：将图像数据写入现有 vga.bin 的 0x4AF00 偏移，生成完整可运行文件

格式说明：
  - 尺寸：256×256 像素，行优先（每行 256 像素，共 256 行）
  - 每像素 32 位，小端字节序 = [B, G, R, 0x00]（即 ARGB=0x00RRGGBB 的小端存储）
  - AM native SDL 掩码：RMASK=0x00ff0000, GMASK=0x0000ff00, BMASK=0x000000ff
  - 默认缩放模式：保持宽高比居中裁剪；--stretch 可强制拉伸

依赖：Python 3 + Pillow
  pip3 install Pillow

用法：
  python3 tools/img2bin.py 你的照片.jpg                     # 输出 bin/myphoto.bin（纯图像）
  python3 tools/img2bin.py 你的照片.jpg -o foo.bin          # 指定输出路径
  python3 tools/img2bin.py 你的照片.jpg --inplace           # 写入 vga.bin -> bin/vga_custom.bin
  python3 tools/img2bin.py 你的照片.jpg --inplace -o bar.bin
  python3 tools/img2bin.py 你的照片.jpg --stretch -o bar.bin # 强制拉伸（不保持比例）
"""

import argparse
import os
import struct
import sys

try:
    from PIL import Image
except ImportError:
    sys.exit("缺少 Pillow 库，请执行: pip3 install Pillow")

# 图像参数
IMG_W = 256
IMG_H = 256
IMG_BYTES = IMG_W * IMG_H * 4  # 262144

# vga.bin 中图像数据的固定偏移
VGA_IMAGE_OFFSET = 0x4AF00
VGA_FILE_SIZE = 569088  # 完整的 vga.bin 应为 569088 字节

# 脚本所在目录 -> 项目根目录
SCRIPT_DIR = os.path.dirname(os.path.abspath(__file__))
PROJECT_ROOT = os.path.dirname(SCRIPT_DIR)

DEFAULT_VGA_SRC = os.path.join(PROJECT_ROOT, "bin", "vga.bin")
DEFAULT_OUT_IMG = os.path.join(PROJECT_ROOT, "bin", "photo.bin")
DEFAULT_OUT_VGA = os.path.join(PROJECT_ROOT, "bin", "vga_custom.bin")


def parse_args() -> argparse.Namespace:
    parser = argparse.ArgumentParser(
        description="图片 → minirvEMU 兼容的 .bin 转换器",
        formatter_class=argparse.RawDescriptionHelpFormatter,
        epilog=__doc__,
    )
    parser.add_argument("image", help="输入图片路径（支持 jpg/png/bmp 等常见格式）")
    parser.add_argument("-o", "--output", help="输出 .bin 路径（默认见说明）")
    parser.add_argument(
        "--inplace",
        action="store_true",
        help="将图像写入 vga.bin 的 0x4AF00 偏移，生成完整可运行文件",
    )
    parser.add_argument(
        "--stretch",
        action="store_true",
        help="强制拉伸到 256x256（不保持宽高比），默认居中裁剪",
    )
    parser.add_argument(
        "--vga-src",
        default=DEFAULT_VGA_SRC,
        help=f"用作模板的 vga.bin 路径（仅 --inplace 时有效，默认: {DEFAULT_VGA_SRC}）",
    )
    return parser.parse_args()


def resize_and_extract_pixels(img: Image.Image, stretch: bool):
    """将图片处理为 256×256 并返回 [B, G, R, 0x00] 字节列表。"""
    w, h = img.size

    if stretch:
        # 强制拉伸，不保持比例
        resized = img.resize((IMG_W, IMG_H), Image.LANCZOS)
    else:
        # 居中裁剪（cover 模式）
        target_aspect = IMG_W / IMG_H
        src_aspect = w / h
        if src_aspect > target_aspect:
            # 原图更宽，裁左右
            new_w = int(h * target_aspect)
            left = (w - new_w) // 2
            cropped = img.crop((left, 0, left + new_w, h))
        else:
            # 原图更高，裁上下
            new_h = int(w / target_aspect)
            top = (h - new_h) // 2
            cropped = img.crop((0, top, w, top + new_h))
        resized = cropped.resize((IMG_W, IMG_H), Image.LANCZOS)

    # 确保 RGBA 模式（有透明通道时用白色做背景）
    if resized.mode == "RGBA":
        bg = Image.new("RGBA", resized.size, (255, 255, 255, 255))
        bg.paste(resized, (0, 0), resized)
        resized = bg.convert("RGB")
    elif resized.mode != "RGB":
        resized = resized.convert("RGB")

    pixels = resized.load()
    raw = bytearray()
    for y in range(IMG_H):
        for x in range(IMG_W):
            r, g, b = pixels[x, y]
            raw += struct.pack("BBBB", b, g, r, 0x00)  # 小端：B G R 0x00

    return bytes(raw)


def main():
    args = parse_args()

    # 读入并处理图片
    if not os.path.isfile(args.image):
        sys.exit(f"错误: 找不到图片文件 '{args.image}'")
    img = Image.open(args.image)
    pixel_data = resize_and_extract_pixels(img, args.stretch)
    assert len(pixel_data) == IMG_BYTES, f"内部错误: 输出 {len(pixel_data)} 字节，期望 {IMG_BYTES}"
    img.close()

    if args.inplace:
        # ---- Inplace 模式: 替换 vga.bin 中的图像区域 ----
        if not os.path.isfile(args.vga_src):
            sys.exit(f"错误: 找不到 vga.bin 模板文件 '{args.vga_src}'")
        with open(args.vga_src, "rb") as f:
            vga_data = bytearray(f.read())

        if len(vga_data) != VGA_FILE_SIZE:
            print(
                f"警告: vga.bin 大小 {len(vga_data)} ≠ 期望 {VGA_FILE_SIZE}，"
                f"仍将尝试写入偏移 0x{VGA_IMAGE_OFFSET:X}"
            )

        # 确保空间足够
        needed = VGA_IMAGE_OFFSET + IMG_BYTES
        if len(vga_data) < needed:
            vga_data.extend(b"\x00" * (needed - len(vga_data)))

        vga_data[VGA_IMAGE_OFFSET : VGA_IMAGE_OFFSET + IMG_BYTES] = pixel_data

        out_path = args.output or DEFAULT_OUT_VGA
        with open(out_path, "wb") as f:
            f.write(vga_data)

        print(f"✅ 已将图像写入 vga.bin 的 0x{VGA_IMAGE_OFFSET:05X} 偏移")
        print(f"   输出文件: {out_path}  ({len(vga_data)} 字节)")
        print(f"   运行模拟器: ./build/minirvEMU-native.elf  (需将 {out_path} 复制或链接到 bin/vga.bin)")
    else:
        # ---- 纯图像模式 ----
        out_path = args.output or DEFAULT_OUT_IMG
        os.makedirs(os.path.dirname(out_path), exist_ok=True)
        with open(out_path, "wb") as f:
            f.write(pixel_data)
        print(f"✅ 已生成纯图像 bin: {out_path}  ({len(pixel_data)} 字节, {IMG_W}×{IMG_H}×4)")
        print(f"   格式: 256×256 BGRA (小端 0x00BBGGRR)")


if __name__ == "__main__":
    main()