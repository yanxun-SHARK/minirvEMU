#include "/home/yanxun_shark/projects/ysyx-workbench/abstract-machine/tools/minirv/inst-replace.h"
	.file	"save.c"
	.option nopic
	.attribute arch, "rv32e2p0_zicsr2p0"
	.attribute unaligned_access, 0
	.attribute stack_align, 4
	.text
.Ltext0:
	.section	.text.RAM_reg,"ax",@progbits
	.align	2
	.globl	RAM_reg
	.hidden	RAM_reg
	.type	RAM_reg, @function
RAM_reg:
.LVL0:
.LFB11:
.LM1:
	.cfi_startproc
.LM2:
.LM3:
	beq	a1,zero,.L1
.LM4:
	li	a5,2
	beq	a3,a5,.L3
	bgt	a3,a5,.L4
	beq	a3,zero,.L5
	li	a5,1
	bne	a3,a5,.L7
.LM5:
.LM6:
	li	a5,1048576
	addi	a5,a5,-2
.LM7:
	addi	a4,a0,3
.LM8:
	bgtu	a4,a5,.L1
.LM9:
.LM10:
	lla	a5,ram
	add	a0,a5,a0
.LVL1:
.LM11:
	srli	a1,a2,8
.LVL2:
.LM12:
	srli	a3,a2,16
.LVL3:
.LM13:
	sb	a2,0(a0)
.LM14:
.LM15:
	add	a5,a5,a4
.LM16:
	sb	a1,1(a0)
.LM17:
.LM18:
	sb	a3,2(a0)
.LM19:
.LM20:
	srli	a2,a2,24
.LVL4:
.LM21:
	sb	a2,0(a5)
	ret
.LVL5:
.L4:
.LM22:
	li	a5,3
	beq	a3,a5,.L8
.L7:
.LM23:
.LM24:
	sw	zero,0(a1)
.LM25:
.L1:
.LM26:
	ret
.L8:
.LM27:
.LM28:
	li	a5,1048576
	addi	a5,a5,-2
	bgtu	a0,a5,.L1
.LM29:
.LM30:
	lla	a5,ram
	add	a5,a5,a0
	sb	a2,0(a5)
	ret
.L5:
.LM31:
.LM32:
	li	a5,1048576
	addi	a5,a5,-2
.LM33:
	addi	a4,a0,3
.LM34:
	bgtu	a4,a5,.L7
.LM35:
.LM36:
	lla	a5,ram
	add	a0,a5,a0
.LVL6:
.LM37:
	lbu	a3,2(a0)
.LVL7:
.LM38:
	add	a4,a5,a4
.LVL8:
.LM39:
	lbu	a5,1(a0)
.LM40:
	lbu	a4,0(a4)
.LM41:
	lbu	a2,0(a0)
.LVL9:
.LM42:
	slli	a5,a5,8
.LM43:
	slli	a3,a3,16
.LM44:
	or	a5,a5,a3
.LM45:
	slli	a4,a4,24
.LM46:
	or	a5,a5,a2
.LM47:
	or	a5,a5,a4
.LM48:
	sw	a5,0(a1)
	ret
.LVL10:
.L3:
.LM49:
.LM50:
	li	a5,1048576
	addi	a5,a5,-2
	bgtu	a0,a5,.L7
.LM51:
.LM52:
	lla	a5,ram
	add	a5,a5,a0
	lbu	a5,0(a5)
	sw	a5,0(a1)
	ret
	.cfi_endproc
.LFE11:
	.size	RAM_reg, .-RAM_reg
	.section	.text.ROM_reg,"ax",@progbits
	.align	2
	.globl	ROM_reg
	.hidden	ROM_reg
	.type	ROM_reg, @function
ROM_reg:
.LVL11:
.LFB12:
.LM53:
	.cfi_startproc
.LM54:
.LM55:
	beq	a1,zero,.L14
.LM56:
.LM57:
	li	a5,1048576
	addi	a5,a5,-2
.LM58:
	addi	a4,a0,3
.LM59:
	bgtu	a4,a5,.L16
.LM60:
.LM61:
	lla	a5,rom
	add	a0,a5,a0
.LVL12:
.LM62:
	lbu	a3,2(a0)
.LM63:
	add	a4,a5,a4
.LVL13:
.LM64:
	lbu	a5,1(a0)
.LM65:
	lbu	a4,0(a4)
.LM66:
	lbu	a2,0(a0)
.LM67:
	slli	a5,a5,8
.LM68:
	slli	a3,a3,16
.LM69:
	or	a5,a5,a3
.LM70:
	slli	a4,a4,24
.LM71:
	or	a5,a5,a2
.LM72:
	or	a5,a5,a4
.LM73:
	sw	a5,0(a1)
	ret
.LVL14:
.L16:
.LM74:
.LM75:
	sw	zero,0(a1)
.L14:
.LM76:
	ret
	.cfi_endproc
.LFE12:
	.size	ROM_reg, .-ROM_reg
	.hidden	rom
	.globl	rom
	.section	.bss.rom,"aw",@nobits
	.align	2
	.type	rom, @object
	.size	rom, 1048575
rom:
	.zero	1048575
	.hidden	ram
	.globl	ram
	.section	.bss.ram,"aw",@nobits
	.align	2
	.type	ram, @object
	.size	ram, 1048575
ram:
	.zero	1048575
	.text
.Letext0:
	.section	.debug_info,"",@progbits
.Ldebug_info0:
	.4byte	0x173
	.2byte	0x5
	.byte	0x1
	.byte	0x4
	.4byte	.Ldebug_abbrev0
	.uleb128 0x6
	.4byte	.LASF20
	.byte	0x1d
	.4byte	.LASF0
	.4byte	.LASF1
	.4byte	.LLRL5
	.4byte	0
	.4byte	.Ldebug_line0
	.uleb128 0x1
	.byte	0x8
	.byte	0x7
	.4byte	.LASF2
	.uleb128 0x1
	.byte	0x4
	.byte	0x7
	.4byte	.LASF3
	.uleb128 0x1
	.byte	0x1
	.byte	0x8
	.4byte	.LASF4
	.uleb128 0x1
	.byte	0x2
	.byte	0x7
	.4byte	.LASF5
	.uleb128 0x1
	.byte	0x4
	.byte	0x7
	.4byte	.LASF6
	.uleb128 0x1
	.byte	0x1
	.byte	0x6
	.4byte	.LASF7
	.uleb128 0x1
	.byte	0x2
	.byte	0x5
	.4byte	.LASF8
	.uleb128 0x7
	.byte	0x4
	.byte	0x5
	.string	"int"
	.uleb128 0x3
	.4byte	.LASF12
	.byte	0x2
	.byte	0x2a
	.byte	0x16
	.4byte	0x2d
	.uleb128 0x1
	.byte	0x8
	.byte	0x5
	.4byte	.LASF9
	.uleb128 0x1
	.byte	0x4
	.byte	0x5
	.4byte	.LASF10
	.uleb128 0x1
	.byte	0x1
	.byte	0x8
	.4byte	.LASF11
	.uleb128 0x3
	.4byte	.LASF13
	.byte	0x3
	.byte	0x1a
	.byte	0x14
	.4byte	0x5e
	.uleb128 0x1
	.byte	0x10
	.byte	0x4
	.4byte	.LASF14
	.uleb128 0x1
	.byte	0x1
	.byte	0x2
	.4byte	.LASF15
	.uleb128 0x8
	.4byte	0x34
	.4byte	0xac
	.uleb128 0x9
	.4byte	0x2d
	.4byte	0xffffe
	.byte	0
	.uleb128 0x4
	.string	"ram"
	.byte	0x25
	.4byte	0x99
	.uleb128 0x4
	.string	"rom"
	.byte	0x26
	.4byte	0x99
	.uleb128 0x5
	.4byte	0xac
	.byte	0x3
	.uleb128 0x5
	.byte	0x3
	.4byte	ram
	.uleb128 0x5
	.4byte	0xb6
	.byte	0x4
	.uleb128 0x5
	.byte	0x3
	.4byte	rom
	.uleb128 0xa
	.4byte	.LASF21
	.byte	0x1
	.byte	0x2f
	.byte	0x6
	.4byte	.LFB12
	.4byte	.LFE12-.LFB12
	.uleb128 0x1
	.byte	0x9c
	.4byte	0x110
	.uleb128 0x2
	.4byte	.LASF16
	.byte	0x2f
	.byte	0x17
	.4byte	0x7f
	.4byte	.LLST4
	.4byte	.LVUS4
	.uleb128 0xb
	.4byte	.LASF18
	.byte	0x1
	.byte	0x2f
	.byte	0x28
	.4byte	0x110
	.uleb128 0x1
	.byte	0x5b
	.byte	0
	.uleb128 0xc
	.byte	0x4
	.4byte	0x7f
	.uleb128 0xd
	.4byte	.LASF22
	.byte	0x1
	.byte	0x6
	.byte	0x6
	.4byte	.LFB11
	.4byte	.LFE11-.LFB11
	.uleb128 0x1
	.byte	0x9c
	.uleb128 0x2
	.4byte	.LASF17
	.byte	0x6
	.byte	0x17
	.4byte	0x7f
	.4byte	.LLST0
	.4byte	.LVUS0
	.uleb128 0x2
	.4byte	.LASF18
	.byte	0x6
	.byte	0x28
	.4byte	0x110
	.4byte	.LLST1
	.4byte	.LVUS1
	.uleb128 0x2
	.4byte	.LASF19
	.byte	0x6
	.byte	0x3a
	.4byte	0x7f
	.4byte	.LLST2
	.4byte	.LVUS2
	.uleb128 0xe
	.string	"sel"
	.byte	0x1
	.byte	0x6
	.byte	0x48
	.4byte	0x57
	.4byte	.LLST3
	.4byte	.LVUS3
	.byte	0
	.byte	0
	.section	.debug_abbrev,"",@progbits
.Ldebug_abbrev0:
	.uleb128 0x1
	.uleb128 0x24
	.byte	0
	.uleb128 0xb
	.uleb128 0xb
	.uleb128 0x3e
	.uleb128 0xb
	.uleb128 0x3
	.uleb128 0xe
	.byte	0
	.byte	0
	.uleb128 0x2
	.uleb128 0x5
	.byte	0
	.uleb128 0x3
	.uleb128 0xe
	.uleb128 0x3a
	.uleb128 0x21
	.sleb128 1
	.uleb128 0x3b
	.uleb128 0xb
	.uleb128 0x39
	.uleb128 0xb
	.uleb128 0x49
	.uleb128 0x13
	.uleb128 0x2
	.uleb128 0x17
	.uleb128 0x2137
	.uleb128 0x17
	.byte	0
	.byte	0
	.uleb128 0x3
	.uleb128 0x16
	.byte	0
	.uleb128 0x3
	.uleb128 0xe
	.uleb128 0x3a
	.uleb128 0xb
	.uleb128 0x3b
	.uleb128 0xb
	.uleb128 0x39
	.uleb128 0xb
	.uleb128 0x49
	.uleb128 0x13
	.byte	0
	.byte	0
	.uleb128 0x4
	.uleb128 0x34
	.byte	0
	.uleb128 0x3
	.uleb128 0x8
	.uleb128 0x3a
	.uleb128 0x21
	.sleb128 4
	.uleb128 0x3b
	.uleb128 0xb
	.uleb128 0x39
	.uleb128 0x21
	.sleb128 22
	.uleb128 0x49
	.uleb128 0x13
	.uleb128 0x3f
	.uleb128 0x19
	.uleb128 0x3c
	.uleb128 0x19
	.byte	0
	.byte	0
	.uleb128 0x5
	.uleb128 0x34
	.byte	0
	.uleb128 0x47
	.uleb128 0x13
	.uleb128 0x3a
	.uleb128 0x21
	.sleb128 1
	.uleb128 0x3b
	.uleb128 0xb
	.uleb128 0x39
	.uleb128 0x21
	.sleb128 15
	.uleb128 0x2
	.uleb128 0x18
	.byte	0
	.byte	0
	.uleb128 0x6
	.uleb128 0x11
	.byte	0x1
	.uleb128 0x25
	.uleb128 0xe
	.uleb128 0x13
	.uleb128 0xb
	.uleb128 0x3
	.uleb128 0x1f
	.uleb128 0x1b
	.uleb128 0x1f
	.uleb128 0x55
	.uleb128 0x17
	.uleb128 0x11
	.uleb128 0x1
	.uleb128 0x10
	.uleb128 0x17
	.byte	0
	.byte	0
	.uleb128 0x7
	.uleb128 0x24
	.byte	0
	.uleb128 0xb
	.uleb128 0xb
	.uleb128 0x3e
	.uleb128 0xb
	.uleb128 0x3
	.uleb128 0x8
	.byte	0
	.byte	0
	.uleb128 0x8
	.uleb128 0x1
	.byte	0x1
	.uleb128 0x49
	.uleb128 0x13
	.uleb128 0x1
	.uleb128 0x13
	.byte	0
	.byte	0
	.uleb128 0x9
	.uleb128 0x21
	.byte	0
	.uleb128 0x49
	.uleb128 0x13
	.uleb128 0x2f
	.uleb128 0x6
	.byte	0
	.byte	0
	.uleb128 0xa
	.uleb128 0x2e
	.byte	0x1
	.uleb128 0x3f
	.uleb128 0x19
	.uleb128 0x3
	.uleb128 0xe
	.uleb128 0x3a
	.uleb128 0xb
	.uleb128 0x3b
	.uleb128 0xb
	.uleb128 0x39
	.uleb128 0xb
	.uleb128 0x27
	.uleb128 0x19
	.uleb128 0x11
	.uleb128 0x1
	.uleb128 0x12
	.uleb128 0x6
	.uleb128 0x40
	.uleb128 0x18
	.uleb128 0x7a
	.uleb128 0x19
	.uleb128 0x1
	.uleb128 0x13
	.byte	0
	.byte	0
	.uleb128 0xb
	.uleb128 0x5
	.byte	0
	.uleb128 0x3
	.uleb128 0xe
	.uleb128 0x3a
	.uleb128 0xb
	.uleb128 0x3b
	.uleb128 0xb
	.uleb128 0x39
	.uleb128 0xb
	.uleb128 0x49
	.uleb128 0x13
	.uleb128 0x2
	.uleb128 0x18
	.byte	0
	.byte	0
	.uleb128 0xc
	.uleb128 0xf
	.byte	0
	.uleb128 0xb
	.uleb128 0xb
	.uleb128 0x49
	.uleb128 0x13
	.byte	0
	.byte	0
	.uleb128 0xd
	.uleb128 0x2e
	.byte	0x1
	.uleb128 0x3f
	.uleb128 0x19
	.uleb128 0x3
	.uleb128 0xe
	.uleb128 0x3a
	.uleb128 0xb
	.uleb128 0x3b
	.uleb128 0xb
	.uleb128 0x39
	.uleb128 0xb
	.uleb128 0x27
	.uleb128 0x19
	.uleb128 0x11
	.uleb128 0x1
	.uleb128 0x12
	.uleb128 0x6
	.uleb128 0x40
	.uleb128 0x18
	.uleb128 0x7a
	.uleb128 0x19
	.byte	0
	.byte	0
	.uleb128 0xe
	.uleb128 0x5
	.byte	0
	.uleb128 0x3
	.uleb128 0x8
	.uleb128 0x3a
	.uleb128 0xb
	.uleb128 0x3b
	.uleb128 0xb
	.uleb128 0x39
	.uleb128 0xb
	.uleb128 0x49
	.uleb128 0x13
	.uleb128 0x2
	.uleb128 0x17
	.uleb128 0x2137
	.uleb128 0x17
	.byte	0
	.byte	0
	.byte	0
	.section	.debug_loclists,"",@progbits
	.4byte	.Ldebug_loc3-.Ldebug_loc2
.Ldebug_loc2:
	.2byte	0x5
	.byte	0x4
	.byte	0
	.4byte	0
.Ldebug_loc0:
.LVUS4:
	.uleb128 0
	.uleb128 0x9
	.uleb128 0x9
	.uleb128 0xb
	.uleb128 0xb
	.uleb128 0x15
	.uleb128 0x15
	.uleb128 0
.LLST4:
	.byte	0x6
	.4byte	.LVL11
	.byte	0x4
	.uleb128 .LVL11-.LVL11
	.uleb128 .LVL12-.LVL11
	.uleb128 0x1
	.byte	0x5a
	.byte	0x4
	.uleb128 .LVL12-.LVL11
	.uleb128 .LVL13-.LVL11
	.uleb128 0x3
	.byte	0x7e
	.sleb128 -3
	.byte	0x9f
	.byte	0x4
	.uleb128 .LVL13-.LVL11
	.uleb128 .LVL14-.LVL11
	.uleb128 0xa
	.byte	0xa3
	.uleb128 0x3
	.byte	0xa5
	.uleb128 0xa
	.uleb128 0x26
	.byte	0xa8
	.uleb128 0x2d
	.byte	0xa8
	.uleb128 0
	.byte	0x9f
	.byte	0x4
	.uleb128 .LVL14-.LVL11
	.uleb128 .LFE12-.LVL11
	.uleb128 0x1
	.byte	0x5a
	.byte	0
.LVUS0:
	.uleb128 0
	.uleb128 0xa
	.uleb128 0xa
	.uleb128 0x15
	.uleb128 0x15
	.uleb128 0x24
	.uleb128 0x24
	.uleb128 0x26
	.uleb128 0x26
	.uleb128 0x30
	.uleb128 0x30
	.uleb128 0
.LLST0:
	.byte	0x6
	.4byte	.LVL0
	.byte	0x4
	.uleb128 .LVL0-.LVL0
	.uleb128 .LVL1-.LVL0
	.uleb128 0x1
	.byte	0x5a
	.byte	0x4
	.uleb128 .LVL1-.LVL0
	.uleb128 .LVL5-.LVL0
	.uleb128 0x3
	.byte	0x7e
	.sleb128 -3
	.byte	0x9f
	.byte	0x4
	.uleb128 .LVL5-.LVL0
	.uleb128 .LVL6-.LVL0
	.uleb128 0x1
	.byte	0x5a
	.byte	0x4
	.uleb128 .LVL6-.LVL0
	.uleb128 .LVL8-.LVL0
	.uleb128 0x3
	.byte	0x7e
	.sleb128 -3
	.byte	0x9f
	.byte	0x4
	.uleb128 .LVL8-.LVL0
	.uleb128 .LVL10-.LVL0
	.uleb128 0xa
	.byte	0xa3
	.uleb128 0x3
	.byte	0xa5
	.uleb128 0xa
	.uleb128 0x26
	.byte	0xa8
	.uleb128 0x2d
	.byte	0xa8
	.uleb128 0
	.byte	0x9f
	.byte	0x4
	.uleb128 .LVL10-.LVL0
	.uleb128 .LFE11-.LVL0
	.uleb128 0x1
	.byte	0x5a
	.byte	0
.LVUS1:
	.uleb128 0
	.uleb128 0xb
	.uleb128 0xb
	.uleb128 0x15
	.uleb128 0x15
	.uleb128 0
.LLST1:
	.byte	0x6
	.4byte	.LVL0
	.byte	0x4
	.uleb128 .LVL0-.LVL0
	.uleb128 .LVL2-.LVL0
	.uleb128 0x1
	.byte	0x5b
	.byte	0x4
	.uleb128 .LVL2-.LVL0
	.uleb128 .LVL5-.LVL0
	.uleb128 0xa
	.byte	0xa3
	.uleb128 0x3
	.byte	0xa5
	.uleb128 0xb
	.uleb128 0x26
	.byte	0xa8
	.uleb128 0x2d
	.byte	0xa8
	.uleb128 0
	.byte	0x9f
	.byte	0x4
	.uleb128 .LVL5-.LVL0
	.uleb128 .LFE11-.LVL0
	.uleb128 0x1
	.byte	0x5b
	.byte	0
.LVUS2:
	.uleb128 0
	.uleb128 0x14
	.uleb128 0x14
	.uleb128 0x15
	.uleb128 0x15
	.uleb128 0x29
	.uleb128 0x29
	.uleb128 0x30
	.uleb128 0x30
	.uleb128 0
.LLST2:
	.byte	0x6
	.4byte	.LVL0
	.byte	0x4
	.uleb128 .LVL0-.LVL0
	.uleb128 .LVL4-.LVL0
	.uleb128 0x1
	.byte	0x5c
	.byte	0x4
	.uleb128 .LVL4-.LVL0
	.uleb128 .LVL5-.LVL0
	.uleb128 0xa
	.byte	0xa3
	.uleb128 0x3
	.byte	0xa5
	.uleb128 0xc
	.uleb128 0x26
	.byte	0xa8
	.uleb128 0x2d
	.byte	0xa8
	.uleb128 0
	.byte	0x9f
	.byte	0x4
	.uleb128 .LVL5-.LVL0
	.uleb128 .LVL9-.LVL0
	.uleb128 0x1
	.byte	0x5c
	.byte	0x4
	.uleb128 .LVL9-.LVL0
	.uleb128 .LVL10-.LVL0
	.uleb128 0xa
	.byte	0xa3
	.uleb128 0x3
	.byte	0xa5
	.uleb128 0xc
	.uleb128 0x26
	.byte	0xa8
	.uleb128 0x2d
	.byte	0xa8
	.uleb128 0
	.byte	0x9f
	.byte	0x4
	.uleb128 .LVL10-.LVL0
	.uleb128 .LFE11-.LVL0
	.uleb128 0x1
	.byte	0x5c
	.byte	0
.LVUS3:
	.uleb128 0
	.uleb128 0xc
	.uleb128 0xc
	.uleb128 0x15
	.uleb128 0x15
	.uleb128 0x25
	.uleb128 0x25
	.uleb128 0x30
	.uleb128 0x30
	.uleb128 0
.LLST3:
	.byte	0x6
	.4byte	.LVL0
	.byte	0x4
	.uleb128 .LVL0-.LVL0
	.uleb128 .LVL3-.LVL0
	.uleb128 0x1
	.byte	0x5d
	.byte	0x4
	.uleb128 .LVL3-.LVL0
	.uleb128 .LVL5-.LVL0
	.uleb128 0xa
	.byte	0xa3
	.uleb128 0x3
	.byte	0xa5
	.uleb128 0xd
	.uleb128 0x26
	.byte	0xa8
	.uleb128 0x2d
	.byte	0xa8
	.uleb128 0
	.byte	0x9f
	.byte	0x4
	.uleb128 .LVL5-.LVL0
	.uleb128 .LVL7-.LVL0
	.uleb128 0x1
	.byte	0x5d
	.byte	0x4
	.uleb128 .LVL7-.LVL0
	.uleb128 .LVL10-.LVL0
	.uleb128 0xa
	.byte	0xa3
	.uleb128 0x3
	.byte	0xa5
	.uleb128 0xd
	.uleb128 0x26
	.byte	0xa8
	.uleb128 0x2d
	.byte	0xa8
	.uleb128 0
	.byte	0x9f
	.byte	0x4
	.uleb128 .LVL10-.LVL0
	.uleb128 .LFE11-.LVL0
	.uleb128 0x1
	.byte	0x5d
	.byte	0
.Ldebug_loc3:
	.section	.debug_aranges,"",@progbits
	.4byte	0x24
	.2byte	0x2
	.4byte	.Ldebug_info0
	.byte	0x4
	.byte	0
	.2byte	0
	.2byte	0
	.4byte	.LFB11
	.4byte	.LFE11-.LFB11
	.4byte	.LFB12
	.4byte	.LFE12-.LFB12
	.4byte	0
	.4byte	0
	.section	.debug_rnglists,"",@progbits
.Ldebug_ranges0:
	.4byte	.Ldebug_ranges3-.Ldebug_ranges2
.Ldebug_ranges2:
	.2byte	0x5
	.byte	0x4
	.byte	0
	.4byte	0
.LLRL5:
	.byte	0x7
	.4byte	.LFB11
	.uleb128 .LFE11-.LFB11
	.byte	0x7
	.4byte	.LFB12
	.uleb128 .LFE12-.LFB12
	.byte	0
.Ldebug_ranges3:
	.section	.debug_line,"",@progbits
.Ldebug_line0:
	.4byte	.LELT0-.LSLT0
.LSLT0:
	.2byte	0x5
	.byte	0x4
	.byte	0
	.4byte	.LELTP0-.LASLTP0
.LASLTP0:
	.byte	0x1
	.byte	0x1
	.byte	0x1
	.byte	0xf6
	.byte	0xf2
	.byte	0xd
	.byte	0
	.byte	0x1
	.byte	0x1
	.byte	0x1
	.byte	0x1
	.byte	0
	.byte	0
	.byte	0
	.byte	0x1
	.byte	0
	.byte	0
	.byte	0x1
	.byte	0x1
	.uleb128 0x1
	.uleb128 0x1f
	.uleb128 0x3
	.4byte	.LASF1
	.4byte	.LASF23
	.4byte	.LASF24
	.byte	0x2
	.uleb128 0x1
	.uleb128 0x1f
	.uleb128 0x2
	.uleb128 0xb
	.uleb128 0x5
	.4byte	.LASF0
	.byte	0
	.4byte	.LASF25
	.byte	0x1
	.4byte	.LASF26
	.byte	0x2
	.4byte	.LASF27
	.byte	0x2
	.4byte	.LASF28
	.byte	0x1
.LELTP0:
	.byte	0
	.uleb128 0x5
	.byte	0x2
	.4byte	.LM1
	.byte	0x1d
	.byte	0x5
	.uleb128 0x1
	.byte	0x9
	.2byte	.LM2-.LM1
	.byte	0x18
	.byte	0x5
	.uleb128 0x5
	.byte	0x9
	.2byte	.LM3-.LM2
	.byte	0x6
	.byte	0x1
	.byte	0x5
	.uleb128 0x8
	.byte	0x9
	.2byte	.LM4-.LM3
	.byte	0x6
	.byte	0x18
	.byte	0x5
	.uleb128 0x5
	.byte	0x9
	.2byte	.LM5-.LM4
	.byte	0x24
	.byte	0x5
	.uleb128 0xd
	.byte	0x9
	.2byte	.LM6-.LM5
	.byte	0x6
	.byte	0x1
	.byte	0x5
	.uleb128 0x10
	.byte	0x9
	.2byte	.LM7-.LM6
	.byte	0x1
	.byte	0x5
	.uleb128 0x17
	.byte	0x9
	.2byte	.LM8-.LM7
	.byte	0x1
	.byte	0x5
	.uleb128 0x10
	.byte	0x9
	.2byte	.LM9-.LM8
	.byte	0x6
	.byte	0x18
	.byte	0x5
	.uleb128 0x11
	.byte	0x9
	.2byte	.LM10-.LM9
	.byte	0x6
	.byte	0x1
	.byte	0x5
	.uleb128 0x1c
	.byte	0x9
	.2byte	.LM11-.LM10
	.byte	0x18
	.byte	0x5
	.uleb128 0x2c
	.byte	0x9
	.2byte	.LM12-.LM11
	.byte	0x18
	.byte	0x5
	.uleb128 0x2c
	.byte	0x9
	.2byte	.LM13-.LM12
	.byte	0x15
	.byte	0x5
	.uleb128 0x1c
	.byte	0x9
	.2byte	.LM14-.LM13
	.byte	0x6
	.byte	0x18
	.byte	0x5
	.uleb128 0x11
	.byte	0x9
	.2byte	.LM15-.LM14
	.byte	0x6
	.byte	0x19
	.byte	0x5
	.uleb128 0x20
	.byte	0x9
	.2byte	.LM16-.LM15
	.byte	0x15
	.byte	0x5
	.uleb128 0x20
	.byte	0x9
	.2byte	.LM17-.LM16
	.byte	0x6
	.byte	0x18
	.byte	0x5
	.uleb128 0x11
	.byte	0x9
	.2byte	.LM18-.LM17
	.byte	0x6
	.byte	0x1
	.byte	0x5
	.uleb128 0x20
	.byte	0x9
	.2byte	.LM19-.LM18
	.byte	0x6
	.byte	0x18
	.byte	0x5
	.uleb128 0x11
	.byte	0x9
	.2byte	.LM20-.LM19
	.byte	0x6
	.byte	0x1
	.byte	0x5
	.uleb128 0x33
	.byte	0x9
	.2byte	.LM21-.LM20
	.byte	0x1
	.byte	0x5
	.uleb128 0x20
	.byte	0x9
	.2byte	.LM22-.LM21
	.byte	0x3
	.sleb128 -17
	.byte	0x1
	.byte	0x5
	.uleb128 0x5
	.byte	0x9
	.2byte	.LM23-.LM22
	.byte	0x6
	.byte	0x38
	.byte	0x5
	.uleb128 0xd
	.byte	0x9
	.2byte	.LM24-.LM23
	.byte	0x6
	.byte	0x1
	.byte	0x5
	.uleb128 0x16
	.byte	0x9
	.2byte	.LM25-.LM24
	.byte	0x6
	.byte	0x18
	.byte	0x5
	.uleb128 0xd
	.byte	0x9
	.2byte	.LM26-.LM25
	.byte	0x6
	.byte	0x19
	.byte	0x5
	.uleb128 0x1
	.byte	0x9
	.2byte	.LM27-.LM26
	.byte	0x6
	.byte	0xf
	.byte	0x5
	.uleb128 0xd
	.byte	0x9
	.2byte	.LM28-.LM27
	.byte	0x6
	.byte	0x1
	.byte	0x5
	.uleb128 0x10
	.byte	0x9
	.2byte	.LM29-.LM28
	.byte	0x6
	.byte	0x18
	.byte	0x5
	.uleb128 0x11
	.byte	0x9
	.2byte	.LM30-.LM29
	.byte	0x6
	.byte	0x1
	.byte	0x5
	.uleb128 0x1c
	.byte	0x9
	.2byte	.LM31-.LM30
	.byte	0x6
	.byte	0x3
	.sleb128 -26
	.byte	0x1
	.byte	0x5
	.uleb128 0xd
	.byte	0x9
	.2byte	.LM32-.LM31
	.byte	0x6
	.byte	0x1
	.byte	0x5
	.uleb128 0x10
	.byte	0x9
	.2byte	.LM33-.LM32
	.byte	0x1
	.byte	0x5
	.uleb128 0x17
	.byte	0x9
	.2byte	.LM34-.LM33
	.byte	0x1
	.byte	0x5
	.uleb128 0x10
	.byte	0x9
	.2byte	.LM35-.LM34
	.byte	0x6
	.byte	0x18
	.byte	0x5
	.uleb128 0x11
	.byte	0x9
	.2byte	.LM36-.LM35
	.byte	0x6
	.byte	0x18
	.byte	0x5
	.uleb128 0x1f
	.byte	0x9
	.2byte	.LM37-.LM36
	.byte	0x18
	.byte	0x5
	.uleb128 0x1f
	.byte	0x9
	.2byte	.LM38-.LM37
	.byte	0x18
	.byte	0x5
	.uleb128 0x1f
	.byte	0x9
	.2byte	.LM39-.LM38
	.byte	0x15
	.byte	0x5
	.uleb128 0x1f
	.byte	0x9
	.2byte	.LM40-.LM39
	.byte	0x19
	.byte	0x5
	.uleb128 0x1f
	.byte	0x9
	.2byte	.LM41-.LM40
	.byte	0x14
	.byte	0x5
	.uleb128 0x28
	.byte	0x9
	.2byte	.LM42-.LM41
	.byte	0x18
	.byte	0x5
	.uleb128 0x2b
	.byte	0x9
	.2byte	.LM43-.LM42
	.byte	0x18
	.byte	0x5
	.uleb128 0x2b
	.byte	0x9
	.2byte	.LM44-.LM43
	.byte	0x16
	.byte	0x5
	.uleb128 0x31
	.byte	0x9
	.2byte	.LM45-.LM44
	.byte	0x19
	.byte	0x5
	.uleb128 0x2b
	.byte	0x9
	.2byte	.LM46-.LM45
	.byte	0x15
	.byte	0x5
	.uleb128 0x31
	.byte	0x9
	.2byte	.LM47-.LM46
	.byte	0x18
	.byte	0x5
	.uleb128 0x32
	.byte	0x9
	.2byte	.LM48-.LM47
	.byte	0x15
	.byte	0x5
	.uleb128 0x1a
	.byte	0x9
	.2byte	.LM49-.LM48
	.byte	0x6
	.byte	0x28
	.byte	0x5
	.uleb128 0xd
	.byte	0x9
	.2byte	.LM50-.LM49
	.byte	0x6
	.byte	0x1
	.byte	0x5
	.uleb128 0x10
	.byte	0x9
	.2byte	.LM51-.LM50
	.byte	0x6
	.byte	0x18
	.byte	0x5
	.uleb128 0x11
	.byte	0x9
	.2byte	.LM52-.LM51
	.byte	0x6
	.byte	0x1
	.byte	0x5
	.uleb128 0x1f
	.byte	0
	.uleb128 0x5
	.byte	0x2
	.4byte	.LFE11
	.byte	0
	.uleb128 0x1
	.byte	0x1
	.byte	0
	.uleb128 0x5
	.byte	0x2
	.4byte	.LM53
	.byte	0x46
	.byte	0x5
	.uleb128 0x1
	.byte	0x9
	.2byte	.LM54-.LM53
	.byte	0x18
	.byte	0x5
	.uleb128 0x5
	.byte	0x9
	.2byte	.LM55-.LM54
	.byte	0x6
	.byte	0x1
	.byte	0x5
	.uleb128 0x8
	.byte	0x9
	.2byte	.LM56-.LM55
	.byte	0x6
	.byte	0x19
	.byte	0x5
	.uleb128 0x5
	.byte	0x9
	.2byte	.LM57-.LM56
	.byte	0x6
	.byte	0x1
	.byte	0x5
	.uleb128 0x8
	.byte	0x9
	.2byte	.LM58-.LM57
	.byte	0x1
	.byte	0x5
	.uleb128 0xf
	.byte	0x9
	.2byte	.LM59-.LM58
	.byte	0x1
	.byte	0x5
	.uleb128 0x8
	.byte	0x9
	.2byte	.LM60-.LM59
	.byte	0x6
	.byte	0x18
	.byte	0x5
	.uleb128 0x9
	.byte	0x9
	.2byte	.LM61-.LM60
	.byte	0x6
	.byte	0x18
	.byte	0x5
	.uleb128 0x18
	.byte	0x9
	.2byte	.LM62-.LM61
	.byte	0x18
	.byte	0x5
	.uleb128 0x18
	.byte	0x9
	.2byte	.LM63-.LM62
	.byte	0x18
	.byte	0x5
	.uleb128 0x18
	.byte	0x9
	.2byte	.LM64-.LM63
	.byte	0x15
	.byte	0x5
	.uleb128 0x18
	.byte	0x9
	.2byte	.LM65-.LM64
	.byte	0x19
	.byte	0x5
	.uleb128 0x18
	.byte	0x9
	.2byte	.LM66-.LM65
	.byte	0x14
	.byte	0x5
	.uleb128 0x20
	.byte	0x9
	.2byte	.LM67-.LM66
	.byte	0x18
	.byte	0x5
	.uleb128 0x24
	.byte	0x9
	.2byte	.LM68-.LM67
	.byte	0x18
	.byte	0x5
	.uleb128 0x24
	.byte	0x9
	.2byte	.LM69-.LM68
	.byte	0x16
	.byte	0x5
	.uleb128 0x2a
	.byte	0x9
	.2byte	.LM70-.LM69
	.byte	0x19
	.byte	0x5
	.uleb128 0x24
	.byte	0x9
	.2byte	.LM71-.LM70
	.byte	0x15
	.byte	0x5
	.uleb128 0x2a
	.byte	0x9
	.2byte	.LM72-.LM71
	.byte	0x18
	.byte	0x5
	.uleb128 0x2b
	.byte	0x9
	.2byte	.LM73-.LM72
	.byte	0x15
	.byte	0x5
	.uleb128 0x12
	.byte	0x9
	.2byte	.LM74-.LM73
	.byte	0x6
	.byte	0x1c
	.byte	0x5
	.uleb128 0x9
	.byte	0x9
	.2byte	.LM75-.LM74
	.byte	0x6
	.byte	0x1
	.byte	0x5
	.uleb128 0x12
	.byte	0x9
	.2byte	.LM76-.LM75
	.byte	0x19
	.byte	0x5
	.uleb128 0x1
	.byte	0
	.uleb128 0x5
	.byte	0x2
	.4byte	.LFE12
	.byte	0
	.uleb128 0x1
	.byte	0x1
.LELT0:
	.section	.debug_str,"MS",@progbits,1
.LASF9:
	.string	"long long int"
.LASF3:
	.string	"unsigned int"
.LASF12:
	.string	"__uint32_t"
.LASF6:
	.string	"long unsigned int"
.LASF2:
	.string	"long long unsigned int"
.LASF19:
	.string	"write_rd"
.LASF21:
	.string	"ROM_reg"
.LASF16:
	.string	"addrr"
.LASF4:
	.string	"unsigned char"
.LASF17:
	.string	"addrw"
.LASF13:
	.string	"uint32_t"
.LASF22:
	.string	"RAM_reg"
.LASF18:
	.string	"read_rd"
.LASF8:
	.string	"short int"
.LASF15:
	.string	"_Bool"
.LASF10:
	.string	"long int"
.LASF20:
	.ascii	"GNU C11 15.2.0 -U _FORTIFY_SOURCE -mcmodel=medany -mstrict-a"
	.ascii	"l"
	.string	"ign -mabi=ilp32e -misa-spec=20191213 -mtls-dialect=trad -march=rv32e_zicsr -g -O2 -O2 -std=gnu11 -fno-asynchronous-unwind-tables -fno-builtin -fno-stack-protector -fvisibility=hidden -fno-pic -fdata-sections -ffunction-sections -fzero-init-padding-bits=all"
.LASF5:
	.string	"short unsigned int"
.LASF7:
	.string	"signed char"
.LASF14:
	.string	"long double"
.LASF11:
	.string	"char"
	.section	.debug_line_str,"MS",@progbits,1
.LASF23:
	.string	"/home/yanxun_shark/projects/minirvEMU/src"
.LASF0:
	.string	"/home/yanxun_shark/projects/minirvEMU/src/save.c"
.LASF25:
	.string	"save.c"
.LASF28:
	.string	"global.h"
.LASF26:
	.string	"types.h"
.LASF27:
	.string	"stdint-uintn.h"
.LASF1:
	.string	"/home/yanxun_shark/projects/minirvEMU"
.LASF24:
	.string	"/usr/riscv64-linux-gnu/include/bits"
	.ident	"GCC: (Ubuntu 15.2.0-16ubuntu1) 15.2.0"
	.section	.note.GNU-stack,"",@progbits
