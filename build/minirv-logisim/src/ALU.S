#include "/home/yanxun_shark/projects/ysyx-workbench/abstract-machine/tools/minirv/inst-replace.h"
	.file	"ALU.c"
	.option nopic
	.attribute arch, "rv32e2p0_zicsr2p0"
	.attribute unaligned_access, 0
	.attribute stack_align, 4
	.text
.Ltext0:
	.section	.text.oder_add,"ax",@progbits
	.align	2
	.globl	oder_add
	.hidden	oder_add
	.type	oder_add, @function
oder_add:
.LFB11:
.LM1:
	.cfi_startproc
.LM2:
.LM3:
	la a5, rd_l; lw a5, 0(a5);
.LM4:
	beq	a5,zero,.L2
.LM5:
.LM6:
	la a2, rs1; lw a2, 0(a2);
.LM7:
	la a3, rs2; lw a3, 0(a3);
.LM8:
	lla	a4,rd
.LM9:
	slli	a2,a2,2
.LM10:
	slli	a3,a3,2
.LM11:
	add	a2,a4,a2
.LM12:
	add	a3,a4,a3
.LM13:
	lw	a2,0(a2)
	lw	a3,0(a3)
.LM14:
	slli	a5,a5,2
	add	a4,a4,a5
.LM15:
	add	a5,a2,a3
.LM16:
	sw	a5,0(a4)
.L2:
.LM17:
.LM18:
	la a5, pc4; lw a5, 0(a5);
.LM19:
	la a4, addr; sw zero, 0(a4);
.LM20:
.LM21:
	la a4, RAM_write; sw zero, 0(a4);
.LM22:
.LM23:
	addi	a5,a5,4
.LM24:
	la a4, pc4; sw a5, 0(a4);
.LM25:
	ret
	.cfi_endproc
.LFE11:
	.size	oder_add, .-oder_add
	.section	.text.oder_addi,"ax",@progbits
	.align	2
	.globl	oder_addi
	.hidden	oder_addi
	.type	oder_addi, @function
oder_addi:
.LFB12:
.LM26:
	.cfi_startproc
.LM27:
.LM28:
	la a5, rd_l; lw a5, 0(a5);
.LM29:
	beq	a5,zero,.L8
.LM30:
.LM31:
	la a4, rs1; lw a4, 0(a4);
.LM32:
	lla	a3,rd
.LM33:
	la a2, imm1; lw a2, 0(a2);
.LM34:
	slli	a4,a4,2
	add	a4,a3,a4
.LM35:
	lw	a4,0(a4)
.LM36:
	slli	a5,a5,2
	add	a3,a3,a5
.LM37:
	add	a5,a4,a2
.LM38:
	sw	a5,0(a3)
.L8:
.LM39:
.LM40:
	la a5, pc4; lw a5, 0(a5);
.LM41:
	la a4, addr; sw zero, 0(a4);
.LM42:
.LM43:
	la a4, RAM_write; sw zero, 0(a4);
.LM44:
.LM45:
	addi	a5,a5,4
.LM46:
	la a4, pc4; sw a5, 0(a4);
.LM47:
	ret
	.cfi_endproc
.LFE12:
	.size	oder_addi, .-oder_addi
	.section	.text.oder_jalr,"ax",@progbits
	.align	2
	.globl	oder_jalr
	.hidden	oder_jalr
	.type	oder_jalr, @function
oder_jalr:
.LFB13:
.LM48:
	.cfi_startproc
.LM49:
.LM50:
	la a5, rs1; lw a5, 0(a5);
	lla	a4,rd
.LM51:
	la a2, imm1; lw a2, 0(a2);
.LM52:
	slli	a5,a5,2
	add	a5,a4,a5
.LM53:
	lw	a5,0(a5)
.LM54:
	la a3, rd_l; lw a3, 0(a3);
.LM55:
	add	a5,a5,a2
.LM56:
	andi	a5,a5,-2
.LVL0:
.LM57:
.LM58:
	beq	a3,zero,.L13
.LM59:
.LM60:
	la a2, pc4; lw a2, 0(a2);
.LM61:
	slli	a3,a3,2
	add	a4,a4,a3
.LM62:
	addi	a3,a2,4
.LM63:
	sw	a3,0(a4)
.L13:
.LM64:
.LM65:
	la a4, addr; sw a5, 0(a4);
.LM66:
.LM67:
	la a4, RAM_write; sw zero, 0(a4);
.LM68:
.LM69:
	la a4, pc4; sw a5, 0(a4);
.LM70:
	ret
	.cfi_endproc
.LFE13:
	.size	oder_jalr, .-oder_jalr
	.section	.text.oder_lui,"ax",@progbits
	.align	2
	.globl	oder_lui
	.hidden	oder_lui
	.type	oder_lui, @function
oder_lui:
.LFB14:
.LM71:
	.cfi_startproc
.LM72:
.LM73:
	la a5, rd_l; lw a5, 0(a5);
.LM74:
	beq	a5,zero,.L18
.LM75:
.LM76:
	la a3, imm3; lw a3, 0(a3);
.LM77:
	lla	a4,rd
	slli	a5,a5,2
	add	a5,a4,a5
.LM78:
	slli	a4,a3,12
.LM79:
	sw	a4,0(a5)
.L18:
.LM80:
.LM81:
	la a5, pc4; lw a5, 0(a5);
.LM82:
	la a4, RAM_write; sw zero, 0(a4);
.LM83:
.LM84:
	addi	a5,a5,4
.LM85:
	la a4, pc4; sw a5, 0(a4);
.LM86:
	ret
	.cfi_endproc
.LFE14:
	.size	oder_lui, .-oder_lui
	.section	.text.oder_lw,"ax",@progbits
	.align	2
	.globl	oder_lw
	.hidden	oder_lw
	.type	oder_lw, @function
oder_lw:
.LFB15:
.LM87:
	.cfi_startproc
.LM88:
.LM89:
	la a4, rs1; lw a4, 0(a4);
	lla	a5,rd
.LM90:
	la a3, imm1; lw a3, 0(a3);
.LM91:
	slli	a4,a4,2
	add	a5,a5,a4
.LM92:
	lw	a4,0(a5)
.LM93:
	la a5, pc4; lw a5, 0(a5);
.LM94:
	la a2, RAM_write; sw zero, 0(a2);
.LM95:
	add	a4,a4,a3
.LM96:
	addi	a5,a5,4
.LM97:
	la a3, addr; sw a4, 0(a3);
.LM98:
.LM99:
.LM100:
	la a4, pc4; sw a5, 0(a4);
.LM101:
	ret
	.cfi_endproc
.LFE15:
	.size	oder_lw, .-oder_lw
	.section	.text.oder_lbu,"ax",@progbits
	.align	2
	.globl	oder_lbu
	.hidden	oder_lbu
	.type	oder_lbu, @function
oder_lbu:
.LFB20:
	.cfi_startproc
.LM102:
	la a4, rs1; lw a4, 0(a4);
	lla	a5,rd
	la a3, imm1; lw a3, 0(a3);
	slli	a4,a4,2
	add	a5,a5,a4
	lw	a4,0(a5)
	la a5, pc4; lw a5, 0(a5);
	la a2, RAM_write; sw zero, 0(a2);
	add	a4,a4,a3
	addi	a5,a5,4
	la a3, addr; sw a4, 0(a3);
	la a4, pc4; sw a5, 0(a4);
	ret
	.cfi_endproc
.LFE20:
	.size	oder_lbu, .-oder_lbu
	.section	.text.oder_sw,"ax",@progbits
	.align	2
	.globl	oder_sw
	.hidden	oder_sw
	.type	oder_sw, @function
oder_sw:
.LFB17:
.LM103:
	.cfi_startproc
.LM104:
.LM105:
	la a5, rs1; lw a5, 0(a5);
.LM106:
	la a2, rs2; lw a2, 0(a2);
.LM107:
	lla	a4,rd
	slli	a5,a5,2
	add	a5,a4,a5
.LM108:
	slli	a2,a2,2
.LM109:
	lw	a3,0(a5)
.LM110:
	add	a4,a4,a2
.LM111:
	la a5, pc4; lw a5, 0(a5);
.LM112:
	la a1, imm2; lw a1, 0(a1);
.LM113:
	lw	a2,0(a4)
.LM114:
	addi	a5,a5,4
.LM115:
	add	a4,a3,a1
.LM116:
	la a3, addr; sw a4, 0(a3);
.LM117:
.LM118:
	la a4, RAM_write; sw a2, 0(a4);
.LM119:
.LM120:
	la a4, pc4; sw a5, 0(a4);
.LM121:
	ret
	.cfi_endproc
.LFE17:
	.size	oder_sw, .-oder_sw
	.section	.text.oder_sb,"ax",@progbits
	.align	2
	.globl	oder_sb
	.hidden	oder_sb
	.type	oder_sb, @function
oder_sb:
.LFB18:
.LM122:
	.cfi_startproc
.LM123:
.LM124:
	la a5, rs1; lw a5, 0(a5);
.LM125:
	la a2, rs2; lw a2, 0(a2);
.LM126:
	lla	a4,rd
	slli	a5,a5,2
	add	a5,a4,a5
.LM127:
	slli	a2,a2,2
.LM128:
	lw	a3,0(a5)
.LM129:
	add	a4,a4,a2
.LM130:
	la a5, pc4; lw a5, 0(a5);
.LM131:
	la a1, imm2; lw a1, 0(a1);
.LM132:
	lbu	a2,0(a4)
.LM133:
	addi	a5,a5,4
.LM134:
	add	a4,a3,a1
.LM135:
	la a3, addr; sw a4, 0(a3);
.LM136:
.LM137:
	la a4, RAM_write; sw a2, 0(a4);
.LM138:
.LM139:
	la a4, pc4; sw a5, 0(a4);
.LM140:
	ret
	.cfi_endproc
.LFE18:
	.size	oder_sb, .-oder_sb
	.hidden	idx
	.globl	idx
	.section	.sbss.idx,"aw",@nobits
	.align	2
	.type	idx, @object
	.size	idx, 4
idx:
	.zero	4
	.hidden	reg
	.globl	reg
	.section	.sbss.reg,"aw",@nobits
	.align	2
	.type	reg, @object
	.size	reg, 4
reg:
	.zero	4
	.hidden	pc4
	.globl	pc4
	.section	.sbss.pc4,"aw",@nobits
	.align	2
	.type	pc4, @object
	.size	pc4, 4
pc4:
	.zero	4
	.hidden	addr
	.globl	addr
	.section	.sbss.addr,"aw",@nobits
	.align	2
	.type	addr, @object
	.size	addr, 4
addr:
	.zero	4
	.hidden	RAM_write
	.globl	RAM_write
	.section	.sbss.RAM_write,"aw",@nobits
	.align	2
	.type	RAM_write, @object
	.size	RAM_write, 4
RAM_write:
	.zero	4
	.hidden	RAM_out
	.globl	RAM_out
	.section	.sbss.RAM_out,"aw",@nobits
	.align	2
	.type	RAM_out, @object
	.size	RAM_out, 4
RAM_out:
	.zero	4
	.hidden	imm3
	.globl	imm3
	.section	.sbss.imm3,"aw",@nobits
	.align	2
	.type	imm3, @object
	.size	imm3, 4
imm3:
	.zero	4
	.hidden	imm2
	.globl	imm2
	.section	.sbss.imm2,"aw",@nobits
	.align	2
	.type	imm2, @object
	.size	imm2, 4
imm2:
	.zero	4
	.hidden	imm1
	.globl	imm1
	.section	.sbss.imm1,"aw",@nobits
	.align	2
	.type	imm1, @object
	.size	imm1, 4
imm1:
	.zero	4
	.hidden	rd_l
	.globl	rd_l
	.section	.sbss.rd_l,"aw",@nobits
	.align	2
	.type	rd_l, @object
	.size	rd_l, 4
rd_l:
	.zero	4
	.hidden	rs2_out
	.globl	rs2_out
	.section	.sbss.rs2_out,"aw",@nobits
	.align	2
	.type	rs2_out, @object
	.size	rs2_out, 4
rs2_out:
	.zero	4
	.hidden	rs1_out
	.globl	rs1_out
	.section	.sbss.rs1_out,"aw",@nobits
	.align	2
	.type	rs1_out, @object
	.size	rs1_out, 4
rs1_out:
	.zero	4
	.hidden	rs2
	.globl	rs2
	.section	.sbss.rs2,"aw",@nobits
	.align	2
	.type	rs2, @object
	.size	rs2, 4
rs2:
	.zero	4
	.hidden	rs1
	.globl	rs1
	.section	.sbss.rs1,"aw",@nobits
	.align	2
	.type	rs1, @object
	.size	rs1, 4
rs1:
	.zero	4
	.hidden	rd
	.globl	rd
	.section	.bss.rd,"aw",@nobits
	.align	2
	.type	rd, @object
	.size	rd, 128
rd:
	.zero	128
	.hidden	y
	.globl	y
	.section	.sbss.y,"aw",@nobits
	.align	2
	.type	y, @object
	.size	y, 4
y:
	.zero	4
	.hidden	x
	.globl	x
	.section	.sbss.x,"aw",@nobits
	.align	2
	.type	x, @object
	.size	x, 4
x:
	.zero	4
	.text
.Letext0:
	.section	.debug_info,"",@progbits
.Ldebug_info0:
	.4byte	0x2cb
	.2byte	0x5
	.byte	0x1
	.byte	0x4
	.4byte	.Ldebug_abbrev0
	.uleb128 0x7
	.4byte	.LASF31
	.byte	0x1d
	.4byte	.LASF0
	.4byte	.LASF1
	.4byte	.LLRL1
	.4byte	0
	.4byte	.Ldebug_line0
	.uleb128 0x2
	.byte	0x1
	.byte	0x8
	.4byte	.LASF2
	.uleb128 0x2
	.byte	0x2
	.byte	0x7
	.4byte	.LASF3
	.uleb128 0x2
	.byte	0x4
	.byte	0x7
	.4byte	.LASF4
	.uleb128 0x2
	.byte	0x4
	.byte	0x7
	.4byte	.LASF5
	.uleb128 0x2
	.byte	0x1
	.byte	0x6
	.4byte	.LASF6
	.uleb128 0x2
	.byte	0x2
	.byte	0x5
	.4byte	.LASF7
	.uleb128 0x8
	.byte	0x4
	.byte	0x5
	.string	"int"
	.uleb128 0x6
	.4byte	.LASF12
	.byte	0x2
	.byte	0x2a
	.byte	0x16
	.4byte	0x34
	.uleb128 0x2
	.byte	0x8
	.byte	0x5
	.4byte	.LASF8
	.uleb128 0x2
	.byte	0x8
	.byte	0x7
	.4byte	.LASF9
	.uleb128 0x2
	.byte	0x4
	.byte	0x5
	.4byte	.LASF10
	.uleb128 0x2
	.byte	0x1
	.byte	0x8
	.4byte	.LASF11
	.uleb128 0x6
	.4byte	.LASF13
	.byte	0x3
	.byte	0x1a
	.byte	0x14
	.4byte	0x57
	.uleb128 0x2
	.byte	0x10
	.byte	0x4
	.4byte	.LASF14
	.uleb128 0x2
	.byte	0x1
	.byte	0x2
	.4byte	.LASF15
	.uleb128 0x9
	.4byte	0x7f
	.4byte	0xa9
	.uleb128 0xa
	.4byte	0x34
	.byte	0x1f
	.byte	0
	.uleb128 0x4
	.string	"rd"
	.byte	0x12
	.byte	0x11
	.4byte	0x99
	.uleb128 0x4
	.string	"rs1"
	.byte	0x13
	.byte	0x11
	.4byte	0x7f
	.uleb128 0x4
	.string	"rs2"
	.byte	0x14
	.byte	0x11
	.4byte	0x7f
	.uleb128 0x3
	.4byte	.LASF16
	.byte	0x15
	.4byte	0x7f
	.uleb128 0x3
	.4byte	.LASF17
	.byte	0x16
	.4byte	0x7f
	.uleb128 0x3
	.4byte	.LASF18
	.byte	0x17
	.4byte	0x7f
	.uleb128 0x3
	.4byte	.LASF19
	.byte	0x18
	.4byte	0x7f
	.uleb128 0x3
	.4byte	.LASF20
	.byte	0x19
	.4byte	0x7f
	.uleb128 0x3
	.4byte	.LASF21
	.byte	0x1a
	.4byte	0x7f
	.uleb128 0x3
	.4byte	.LASF22
	.byte	0x1b
	.4byte	0x7f
	.uleb128 0x3
	.4byte	.LASF23
	.byte	0x1c
	.4byte	0x7f
	.uleb128 0x3
	.4byte	.LASF24
	.byte	0x1d
	.4byte	0x7f
	.uleb128 0x4
	.string	"pc4"
	.byte	0x1e
	.byte	0x11
	.4byte	0x7f
	.uleb128 0x4
	.string	"reg"
	.byte	0x1f
	.byte	0x11
	.4byte	0x7f
	.uleb128 0x4
	.string	"idx"
	.byte	0x20
	.byte	0x11
	.4byte	0x7f
	.uleb128 0x4
	.string	"x"
	.byte	0x22
	.byte	0xc
	.4byte	0x50
	.uleb128 0x4
	.string	"y"
	.byte	0x23
	.byte	0xc
	.4byte	0x50
	.uleb128 0x1
	.4byte	0x144
	.byte	0x6
	.byte	0x5
	.uleb128 0x5
	.byte	0x3
	.4byte	x
	.uleb128 0x1
	.4byte	0x14d
	.byte	0x7
	.byte	0x5
	.uleb128 0x5
	.byte	0x3
	.4byte	y
	.uleb128 0x1
	.4byte	0xa9
	.byte	0x8
	.byte	0xa
	.uleb128 0x5
	.byte	0x3
	.4byte	rd
	.uleb128 0x1
	.4byte	0xb3
	.byte	0x9
	.byte	0xa
	.uleb128 0x5
	.byte	0x3
	.4byte	rs1
	.uleb128 0x1
	.4byte	0xbe
	.byte	0xa
	.byte	0xa
	.uleb128 0x5
	.byte	0x3
	.4byte	rs2
	.uleb128 0x1
	.4byte	0xc9
	.byte	0xb
	.byte	0xa
	.uleb128 0x5
	.byte	0x3
	.4byte	rs1_out
	.uleb128 0x1
	.4byte	0xd3
	.byte	0xc
	.byte	0xa
	.uleb128 0x5
	.byte	0x3
	.4byte	rs2_out
	.uleb128 0x1
	.4byte	0xdd
	.byte	0xd
	.byte	0xa
	.uleb128 0x5
	.byte	0x3
	.4byte	rd_l
	.uleb128 0x1
	.4byte	0xe7
	.byte	0xe
	.byte	0xa
	.uleb128 0x5
	.byte	0x3
	.4byte	imm1
	.uleb128 0x1
	.4byte	0xf1
	.byte	0xf
	.byte	0xa
	.uleb128 0x5
	.byte	0x3
	.4byte	imm2
	.uleb128 0x1
	.4byte	0xfb
	.byte	0x10
	.byte	0xa
	.uleb128 0x5
	.byte	0x3
	.4byte	imm3
	.uleb128 0x1
	.4byte	0x105
	.byte	0x11
	.byte	0xa
	.uleb128 0x5
	.byte	0x3
	.4byte	RAM_out
	.uleb128 0x1
	.4byte	0x10f
	.byte	0x12
	.byte	0xa
	.uleb128 0x5
	.byte	0x3
	.4byte	RAM_write
	.uleb128 0x1
	.4byte	0x119
	.byte	0x13
	.byte	0xa
	.uleb128 0x5
	.byte	0x3
	.4byte	addr
	.uleb128 0x1
	.4byte	0x123
	.byte	0x14
	.byte	0xa
	.uleb128 0x5
	.byte	0x3
	.4byte	pc4
	.uleb128 0x1
	.4byte	0x12e
	.byte	0x15
	.byte	0xa
	.uleb128 0x5
	.byte	0x3
	.4byte	reg
	.uleb128 0x1
	.4byte	0x139
	.byte	0x16
	.byte	0xa
	.uleb128 0x5
	.byte	0x3
	.4byte	idx
	.uleb128 0x5
	.4byte	.LASF25
	.byte	0x4e
	.4byte	.LFB18
	.4byte	.LFE18-.LFB18
	.uleb128 0x1
	.byte	0x9c
	.uleb128 0x5
	.4byte	.LASF26
	.byte	0x47
	.4byte	.LFB17
	.4byte	.LFE17-.LFB17
	.uleb128 0x1
	.byte	0x9c
	.uleb128 0xb
	.4byte	.LASF32
	.byte	0x1
	.byte	0x40
	.byte	0x6
	.uleb128 0xc
	.4byte	.LASF33
	.byte	0x1
	.byte	0x39
	.byte	0x6
	.byte	0x1
	.uleb128 0x5
	.4byte	.LASF27
	.byte	0x31
	.4byte	.LFB14
	.4byte	.LFE14-.LFB14
	.uleb128 0x1
	.byte	0x9c
	.uleb128 0xd
	.4byte	.LASF34
	.byte	0x1
	.byte	0x28
	.byte	0x6
	.4byte	.LFB13
	.4byte	.LFE13-.LFB13
	.uleb128 0x1
	.byte	0x9c
	.4byte	0x29f
	.uleb128 0xe
	.4byte	.LASF28
	.byte	0x1
	.byte	0x2a
	.byte	0xe
	.4byte	0x7f
	.4byte	.LLST0
	.4byte	.LVUS0
	.byte	0
	.uleb128 0x5
	.4byte	.LASF29
	.byte	0x20
	.4byte	.LFB12
	.4byte	.LFE12-.LFB12
	.uleb128 0x1
	.byte	0x9c
	.uleb128 0x5
	.4byte	.LASF30
	.byte	0x18
	.4byte	.LFB11
	.4byte	.LFE11-.LFB11
	.uleb128 0x1
	.byte	0x9c
	.uleb128 0xf
	.4byte	0x25b
	.4byte	.LFB15
	.4byte	.LFE15-.LFB15
	.uleb128 0x1
	.byte	0x9c
	.byte	0
	.section	.debug_abbrev,"",@progbits
.Ldebug_abbrev0:
	.uleb128 0x1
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
	.uleb128 0xb
	.uleb128 0x2
	.uleb128 0x18
	.byte	0
	.byte	0
	.uleb128 0x2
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
	.uleb128 0x3
	.uleb128 0x34
	.byte	0
	.uleb128 0x3
	.uleb128 0xe
	.uleb128 0x3a
	.uleb128 0x21
	.sleb128 4
	.uleb128 0x3b
	.uleb128 0xb
	.uleb128 0x39
	.uleb128 0x21
	.sleb128 17
	.uleb128 0x49
	.uleb128 0x13
	.uleb128 0x3f
	.uleb128 0x19
	.uleb128 0x3c
	.uleb128 0x19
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
	.uleb128 0xb
	.uleb128 0x49
	.uleb128 0x13
	.uleb128 0x3f
	.uleb128 0x19
	.uleb128 0x3c
	.uleb128 0x19
	.byte	0
	.byte	0
	.uleb128 0x5
	.uleb128 0x2e
	.byte	0
	.uleb128 0x3f
	.uleb128 0x19
	.uleb128 0x3
	.uleb128 0xe
	.uleb128 0x3a
	.uleb128 0x21
	.sleb128 1
	.uleb128 0x3b
	.uleb128 0xb
	.uleb128 0x39
	.uleb128 0x21
	.sleb128 6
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
	.uleb128 0x6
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
	.uleb128 0x7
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
	.uleb128 0x8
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
	.uleb128 0x9
	.uleb128 0x1
	.byte	0x1
	.uleb128 0x49
	.uleb128 0x13
	.uleb128 0x1
	.uleb128 0x13
	.byte	0
	.byte	0
	.uleb128 0xa
	.uleb128 0x21
	.byte	0
	.uleb128 0x49
	.uleb128 0x13
	.uleb128 0x2f
	.uleb128 0xb
	.byte	0
	.byte	0
	.uleb128 0xb
	.uleb128 0x2e
	.byte	0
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
	.byte	0
	.byte	0
	.uleb128 0xc
	.uleb128 0x2e
	.byte	0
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
	.uleb128 0x20
	.uleb128 0xb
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
	.uleb128 0xe
	.uleb128 0x34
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
	.uleb128 0x17
	.uleb128 0x2137
	.uleb128 0x17
	.byte	0
	.byte	0
	.uleb128 0xf
	.uleb128 0x2e
	.byte	0
	.uleb128 0x31
	.uleb128 0x13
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
	.byte	0
	.section	.debug_loclists,"",@progbits
	.4byte	.Ldebug_loc3-.Ldebug_loc2
.Ldebug_loc2:
	.2byte	0x5
	.byte	0x4
	.byte	0
	.4byte	0
.Ldebug_loc0:
.LVUS0:
	.uleb128 0x9
	.uleb128 0
.LLST0:
	.byte	0x8
	.4byte	.LVL0
	.uleb128 .LFE13-.LVL0
	.uleb128 0x1
	.byte	0x5f
	.byte	0
.Ldebug_loc3:
	.section	.debug_aranges,"",@progbits
	.4byte	0x54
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
	.4byte	.LFB13
	.4byte	.LFE13-.LFB13
	.4byte	.LFB14
	.4byte	.LFE14-.LFB14
	.4byte	.LFB15
	.4byte	.LFE15-.LFB15
	.4byte	.LFB20
	.4byte	.LFE20-.LFB20
	.4byte	.LFB17
	.4byte	.LFE17-.LFB17
	.4byte	.LFB18
	.4byte	.LFE18-.LFB18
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
.LLRL1:
	.byte	0x7
	.4byte	.LFB11
	.uleb128 .LFE11-.LFB11
	.byte	0x7
	.4byte	.LFB12
	.uleb128 .LFE12-.LFB12
	.byte	0x7
	.4byte	.LFB13
	.uleb128 .LFE13-.LFB13
	.byte	0x7
	.4byte	.LFB14
	.uleb128 .LFE14-.LFB14
	.byte	0x7
	.4byte	.LFB15
	.uleb128 .LFE15-.LFB15
	.byte	0x7
	.4byte	.LFB20
	.uleb128 .LFE20-.LFB20
	.byte	0x7
	.4byte	.LFB17
	.uleb128 .LFE17-.LFB17
	.byte	0x7
	.4byte	.LFB18
	.uleb128 .LFE18-.LFB18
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
	.4byte	.LASF35
	.4byte	.LASF36
	.byte	0x2
	.uleb128 0x1
	.uleb128 0x1f
	.uleb128 0x2
	.uleb128 0xb
	.uleb128 0x5
	.4byte	.LASF0
	.byte	0
	.4byte	.LASF37
	.byte	0x1
	.4byte	.LASF38
	.byte	0x2
	.4byte	.LASF39
	.byte	0x2
	.4byte	.LASF40
	.byte	0x1
.LELTP0:
	.byte	0
	.uleb128 0x5
	.byte	0x2
	.4byte	.LM1
	.byte	0x2f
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
	.uleb128 0xe
	.byte	0x9
	.2byte	.LM4-.LM3
	.byte	0x1
	.byte	0x5
	.uleb128 0x8
	.byte	0x9
	.2byte	.LM5-.LM4
	.byte	0
	.uleb128 0x2
	.byte	0x4
	.uleb128 0x1
	.byte	0x6
	.byte	0x1
	.byte	0x5
	.uleb128 0x14
	.byte	0x9
	.2byte	.LM6-.LM5
	.byte	0x6
	.byte	0x1
	.byte	0x5
	.uleb128 0x21
	.byte	0x9
	.2byte	.LM7-.LM6
	.byte	0x1
	.byte	0x5
	.uleb128 0x2b
	.byte	0x9
	.2byte	.LM8-.LM7
	.byte	0x1
	.byte	0x5
	.uleb128 0x1d
	.byte	0x9
	.2byte	.LM9-.LM8
	.byte	0x1
	.byte	0x5
	.uleb128 0x21
	.byte	0x9
	.2byte	.LM10-.LM9
	.byte	0x1
	.byte	0x5
	.uleb128 0x2b
	.byte	0x9
	.2byte	.LM11-.LM10
	.byte	0x1
	.byte	0x5
	.uleb128 0x21
	.byte	0x9
	.2byte	.LM12-.LM11
	.byte	0x1
	.byte	0x5
	.uleb128 0x2b
	.byte	0x9
	.2byte	.LM13-.LM12
	.byte	0x1
	.byte	0x5
	.uleb128 0x27
	.byte	0x9
	.2byte	.LM14-.LM13
	.byte	0x1
	.byte	0x5
	.uleb128 0x1d
	.byte	0x9
	.2byte	.LM15-.LM14
	.byte	0x1
	.byte	0x5
	.uleb128 0x27
	.byte	0x9
	.2byte	.LM16-.LM15
	.byte	0x1
	.byte	0x5
	.uleb128 0x1d
	.byte	0x9
	.2byte	.LM17-.LM16
	.byte	0
	.uleb128 0x2
	.byte	0x4
	.uleb128 0
	.byte	0x6
	.byte	0x18
	.byte	0x5
	.uleb128 0x5
	.byte	0x9
	.2byte	.LM18-.LM17
	.byte	0x6
	.byte	0x19
	.byte	0x5
	.uleb128 0xf
	.byte	0x9
	.2byte	.LM19-.LM18
	.byte	0x15
	.byte	0x5
	.uleb128 0xa
	.byte	0x9
	.2byte	.LM20-.LM19
	.byte	0x6
	.byte	0x18
	.byte	0x5
	.uleb128 0x5
	.byte	0x9
	.2byte	.LM21-.LM20
	.byte	0x6
	.byte	0x1
	.byte	0x5
	.uleb128 0xf
	.byte	0x9
	.2byte	.LM22-.LM21
	.byte	0x6
	.byte	0x18
	.byte	0x5
	.uleb128 0x5
	.byte	0x9
	.2byte	.LM23-.LM22
	.byte	0x6
	.byte	0x1
	.byte	0x5
	.uleb128 0xf
	.byte	0x9
	.2byte	.LM24-.LM23
	.byte	0x1
	.byte	0x5
	.uleb128 0x9
	.byte	0x9
	.2byte	.LM25-.LM24
	.byte	0x18
	.byte	0x5
	.uleb128 0x1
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
	.4byte	.LM26
	.byte	0x37
	.byte	0x5
	.uleb128 0x1
	.byte	0x9
	.2byte	.LM27-.LM26
	.byte	0x18
	.byte	0x5
	.uleb128 0x5
	.byte	0x9
	.2byte	.LM28-.LM27
	.byte	0x6
	.byte	0x1
	.byte	0x5
	.uleb128 0xe
	.byte	0x9
	.2byte	.LM29-.LM28
	.byte	0x1
	.byte	0x5
	.uleb128 0x8
	.byte	0x9
	.2byte	.LM30-.LM29
	.byte	0
	.uleb128 0x2
	.byte	0x4
	.uleb128 0x1
	.byte	0x6
	.byte	0x1
	.byte	0x5
	.uleb128 0x14
	.byte	0x9
	.2byte	.LM31-.LM30
	.byte	0x6
	.byte	0x1
	.byte	0x5
	.uleb128 0x21
	.byte	0x9
	.2byte	.LM32-.LM31
	.byte	0x1
	.byte	0x5
	.uleb128 0x1d
	.byte	0x9
	.2byte	.LM33-.LM32
	.byte	0x1
	.byte	0x5
	.uleb128 0x27
	.byte	0x9
	.2byte	.LM34-.LM33
	.byte	0x1
	.byte	0x5
	.uleb128 0x21
	.byte	0x9
	.2byte	.LM35-.LM34
	.byte	0x1
	.byte	0x5
	.uleb128 0x27
	.byte	0x9
	.2byte	.LM36-.LM35
	.byte	0x1
	.byte	0x5
	.uleb128 0x1d
	.byte	0x9
	.2byte	.LM37-.LM36
	.byte	0x1
	.byte	0x5
	.uleb128 0x27
	.byte	0x9
	.2byte	.LM38-.LM37
	.byte	0x1
	.byte	0x5
	.uleb128 0x1d
	.byte	0x9
	.2byte	.LM39-.LM38
	.byte	0
	.uleb128 0x2
	.byte	0x4
	.uleb128 0
	.byte	0x6
	.byte	0x18
	.byte	0x5
	.uleb128 0x5
	.byte	0x9
	.2byte	.LM40-.LM39
	.byte	0x6
	.byte	0x19
	.byte	0x5
	.uleb128 0xf
	.byte	0x9
	.2byte	.LM41-.LM40
	.byte	0x15
	.byte	0x5
	.uleb128 0xa
	.byte	0x9
	.2byte	.LM42-.LM41
	.byte	0x6
	.byte	0x18
	.byte	0x5
	.uleb128 0x5
	.byte	0x9
	.2byte	.LM43-.LM42
	.byte	0x6
	.byte	0x1
	.byte	0x5
	.uleb128 0xf
	.byte	0x9
	.2byte	.LM44-.LM43
	.byte	0x6
	.byte	0x18
	.byte	0x5
	.uleb128 0x5
	.byte	0x9
	.2byte	.LM45-.LM44
	.byte	0x6
	.byte	0x1
	.byte	0x5
	.uleb128 0xf
	.byte	0x9
	.2byte	.LM46-.LM45
	.byte	0x1
	.byte	0x5
	.uleb128 0x9
	.byte	0x9
	.2byte	.LM47-.LM46
	.byte	0x18
	.byte	0x5
	.uleb128 0x1
	.byte	0
	.uleb128 0x5
	.byte	0x2
	.4byte	.LFE12
	.byte	0
	.uleb128 0x1
	.byte	0x1
	.byte	0
	.uleb128 0x5
	.byte	0x2
	.4byte	.LM48
	.byte	0x3f
	.byte	0x5
	.uleb128 0x1
	.byte	0x9
	.2byte	.LM49-.LM48
	.byte	0x18
	.byte	0x5
	.uleb128 0x5
	.byte	0x9
	.2byte	.LM50-.LM49
	.byte	0x6
	.byte	0x1
	.byte	0x5
	.uleb128 0x1a
	.byte	0x9
	.2byte	.LM51-.LM50
	.byte	0x1
	.byte	0x5
	.uleb128 0x20
	.byte	0x9
	.2byte	.LM52-.LM51
	.byte	0x1
	.byte	0x5
	.uleb128 0x1a
	.byte	0x9
	.2byte	.LM53-.LM52
	.byte	0x1
	.byte	0x5
	.uleb128 0x20
	.byte	0x9
	.2byte	.LM54-.LM53
	.byte	0x18
	.byte	0x5
	.uleb128 0xe
	.byte	0x9
	.2byte	.LM55-.LM54
	.byte	0x16
	.byte	0x5
	.uleb128 0x20
	.byte	0x9
	.2byte	.LM56-.LM55
	.byte	0x1
	.byte	0x5
	.uleb128 0xe
	.byte	0x9
	.2byte	.LM57-.LM56
	.byte	0x6
	.byte	0x18
	.byte	0x5
	.uleb128 0x5
	.byte	0x9
	.2byte	.LM58-.LM57
	.byte	0x6
	.byte	0x1
	.byte	0x5
	.uleb128 0x8
	.byte	0x9
	.2byte	.LM59-.LM58
	.byte	0
	.uleb128 0x2
	.byte	0x4
	.uleb128 0x1
	.byte	0x6
	.byte	0x1
	.byte	0x5
	.uleb128 0x14
	.byte	0x9
	.2byte	.LM60-.LM59
	.byte	0x6
	.byte	0x1
	.byte	0x5
	.uleb128 0x23
	.byte	0x9
	.2byte	.LM61-.LM60
	.byte	0x1
	.byte	0x5
	.uleb128 0x1d
	.byte	0x9
	.2byte	.LM62-.LM61
	.byte	0x1
	.byte	0x5
	.uleb128 0x23
	.byte	0x9
	.2byte	.LM63-.LM62
	.byte	0x1
	.byte	0x5
	.uleb128 0x1d
	.byte	0x9
	.2byte	.LM64-.LM63
	.byte	0
	.uleb128 0x2
	.byte	0x4
	.uleb128 0
	.byte	0x6
	.byte	0x18
	.byte	0x5
	.uleb128 0x5
	.byte	0x9
	.2byte	.LM65-.LM64
	.byte	0x6
	.byte	0x1
	.byte	0x5
	.uleb128 0xa
	.byte	0x9
	.2byte	.LM66-.LM65
	.byte	0x6
	.byte	0x18
	.byte	0x5
	.uleb128 0x5
	.byte	0x9
	.2byte	.LM67-.LM66
	.byte	0x6
	.byte	0x1
	.byte	0x5
	.uleb128 0xf
	.byte	0x9
	.2byte	.LM68-.LM67
	.byte	0x6
	.byte	0x18
	.byte	0x5
	.uleb128 0x5
	.byte	0x9
	.2byte	.LM69-.LM68
	.byte	0x6
	.byte	0x1
	.byte	0x5
	.uleb128 0x9
	.byte	0x9
	.2byte	.LM70-.LM69
	.byte	0x18
	.byte	0x5
	.uleb128 0x1
	.byte	0
	.uleb128 0x5
	.byte	0x2
	.4byte	.LFE13
	.byte	0
	.uleb128 0x1
	.byte	0x1
	.byte	0
	.uleb128 0x5
	.byte	0x2
	.4byte	.LM71
	.byte	0x48
	.byte	0x5
	.uleb128 0x1
	.byte	0x9
	.2byte	.LM72-.LM71
	.byte	0x18
	.byte	0x5
	.uleb128 0x5
	.byte	0x9
	.2byte	.LM73-.LM72
	.byte	0x6
	.byte	0x1
	.byte	0x5
	.uleb128 0xe
	.byte	0x9
	.2byte	.LM74-.LM73
	.byte	0x1
	.byte	0x5
	.uleb128 0x8
	.byte	0x9
	.2byte	.LM75-.LM74
	.byte	0
	.uleb128 0x2
	.byte	0x4
	.uleb128 0x1
	.byte	0x6
	.byte	0x1
	.byte	0x5
	.uleb128 0x14
	.byte	0x9
	.2byte	.LM76-.LM75
	.byte	0x6
	.byte	0x1
	.byte	0x5
	.uleb128 0x24
	.byte	0x9
	.2byte	.LM77-.LM76
	.byte	0x1
	.byte	0x5
	.uleb128 0x1d
	.byte	0x9
	.2byte	.LM78-.LM77
	.byte	0x1
	.byte	0x5
	.uleb128 0x24
	.byte	0x9
	.2byte	.LM79-.LM78
	.byte	0x1
	.byte	0x5
	.uleb128 0x1d
	.byte	0x9
	.2byte	.LM80-.LM79
	.byte	0
	.uleb128 0x2
	.byte	0x4
	.uleb128 0
	.byte	0x6
	.byte	0x18
	.byte	0x5
	.uleb128 0x5
	.byte	0x9
	.2byte	.LM81-.LM80
	.byte	0x6
	.byte	0x18
	.byte	0x5
	.uleb128 0xf
	.byte	0x9
	.2byte	.LM82-.LM81
	.byte	0x16
	.byte	0x5
	.uleb128 0xf
	.byte	0x9
	.2byte	.LM83-.LM82
	.byte	0x6
	.byte	0x18
	.byte	0x5
	.uleb128 0x5
	.byte	0x9
	.2byte	.LM84-.LM83
	.byte	0x6
	.byte	0x1
	.byte	0x5
	.uleb128 0xf
	.byte	0x9
	.2byte	.LM85-.LM84
	.byte	0x1
	.byte	0x5
	.uleb128 0x9
	.byte	0x9
	.2byte	.LM86-.LM85
	.byte	0x18
	.byte	0x5
	.uleb128 0x1
	.byte	0
	.uleb128 0x5
	.byte	0x2
	.4byte	.LFE14
	.byte	0
	.uleb128 0x1
	.byte	0x1
	.byte	0
	.uleb128 0x5
	.byte	0x2
	.4byte	.LM87
	.byte	0x50
	.byte	0x5
	.uleb128 0x1
	.byte	0x9
	.2byte	.LM88-.LM87
	.byte	0x18
	.byte	0x5
	.uleb128 0x5
	.byte	0x9
	.2byte	.LM89-.LM88
	.byte	0x6
	.byte	0x1
	.byte	0x5
	.uleb128 0x15
	.byte	0x9
	.2byte	.LM90-.LM89
	.byte	0x1
	.byte	0x5
	.uleb128 0x11
	.byte	0x9
	.2byte	.LM91-.LM90
	.byte	0x1
	.byte	0x5
	.uleb128 0x15
	.byte	0x9
	.2byte	.LM92-.LM91
	.byte	0x1
	.byte	0x5
	.uleb128 0x11
	.byte	0x9
	.2byte	.LM93-.LM92
	.byte	0x19
	.byte	0x5
	.uleb128 0xf
	.byte	0x9
	.2byte	.LM94-.LM93
	.byte	0x16
	.byte	0x5
	.uleb128 0xf
	.byte	0x9
	.2byte	.LM95-.LM94
	.byte	0x16
	.byte	0x5
	.uleb128 0x11
	.byte	0x9
	.2byte	.LM96-.LM95
	.byte	0x19
	.byte	0x5
	.uleb128 0xf
	.byte	0x9
	.2byte	.LM97-.LM96
	.byte	0x15
	.byte	0x5
	.uleb128 0xa
	.byte	0x9
	.2byte	.LM98-.LM97
	.byte	0x6
	.byte	0x18
	.byte	0x5
	.uleb128 0x5
	.byte	0x9
	.2byte	.LM99-.LM98
	.byte	0x18
	.byte	0x5
	.uleb128 0x5
	.byte	0x9
	.2byte	.LM100-.LM99
	.byte	0x6
	.byte	0x1
	.byte	0x5
	.uleb128 0x9
	.byte	0x9
	.2byte	.LM101-.LM100
	.byte	0x18
	.byte	0x5
	.uleb128 0x1
	.byte	0
	.uleb128 0x5
	.byte	0x2
	.4byte	.LFE15
	.byte	0
	.uleb128 0x1
	.byte	0x1
	.byte	0
	.uleb128 0x5
	.byte	0x2
	.4byte	.LM102
	.byte	0x56
	.byte	0x5
	.uleb128 0x6
	.byte	0
	.uleb128 0x5
	.byte	0x2
	.4byte	.LFE20
	.byte	0
	.uleb128 0x1
	.byte	0x1
	.byte	0
	.uleb128 0x5
	.byte	0x2
	.4byte	.LM103
	.byte	0x5e
	.byte	0x5
	.uleb128 0x1
	.byte	0x9
	.2byte	.LM104-.LM103
	.byte	0x18
	.byte	0x5
	.uleb128 0x5
	.byte	0x9
	.2byte	.LM105-.LM104
	.byte	0x6
	.byte	0x1
	.byte	0x5
	.uleb128 0x15
	.byte	0x9
	.2byte	.LM106-.LM105
	.byte	0x18
	.byte	0x5
	.uleb128 0x13
	.byte	0x9
	.2byte	.LM107-.LM106
	.byte	0x16
	.byte	0x5
	.uleb128 0x15
	.byte	0x9
	.2byte	.LM108-.LM107
	.byte	0x18
	.byte	0x5
	.uleb128 0x13
	.byte	0x9
	.2byte	.LM109-.LM108
	.byte	0x16
	.byte	0x5
	.uleb128 0x11
	.byte	0x9
	.2byte	.LM110-.LM109
	.byte	0x18
	.byte	0x5
	.uleb128 0x13
	.byte	0x9
	.2byte	.LM111-.LM110
	.byte	0x18
	.byte	0x5
	.uleb128 0xf
	.byte	0x9
	.2byte	.LM112-.LM111
	.byte	0x15
	.byte	0x5
	.uleb128 0x11
	.byte	0x9
	.2byte	.LM113-.LM112
	.byte	0x18
	.byte	0x5
	.uleb128 0xf
	.byte	0x9
	.2byte	.LM114-.LM113
	.byte	0x18
	.byte	0x5
	.uleb128 0xf
	.byte	0x9
	.2byte	.LM115-.LM114
	.byte	0x15
	.byte	0x5
	.uleb128 0x11
	.byte	0x9
	.2byte	.LM116-.LM115
	.byte	0x1
	.byte	0x5
	.uleb128 0xa
	.byte	0x9
	.2byte	.LM117-.LM116
	.byte	0x6
	.byte	0x18
	.byte	0x5
	.uleb128 0x5
	.byte	0x9
	.2byte	.LM118-.LM117
	.byte	0x6
	.byte	0x1
	.byte	0x5
	.uleb128 0xf
	.byte	0x9
	.2byte	.LM119-.LM118
	.byte	0x6
	.byte	0x18
	.byte	0x5
	.uleb128 0x5
	.byte	0x9
	.2byte	.LM120-.LM119
	.byte	0x6
	.byte	0x1
	.byte	0x5
	.uleb128 0x9
	.byte	0x9
	.2byte	.LM121-.LM120
	.byte	0x18
	.byte	0x5
	.uleb128 0x1
	.byte	0
	.uleb128 0x5
	.byte	0x2
	.4byte	.LFE17
	.byte	0
	.uleb128 0x1
	.byte	0x1
	.byte	0
	.uleb128 0x5
	.byte	0x2
	.4byte	.LM122
	.byte	0x65
	.byte	0x5
	.uleb128 0x1
	.byte	0x9
	.2byte	.LM123-.LM122
	.byte	0x18
	.byte	0x5
	.uleb128 0x5
	.byte	0x9
	.2byte	.LM124-.LM123
	.byte	0x6
	.byte	0x1
	.byte	0x5
	.uleb128 0x15
	.byte	0x9
	.2byte	.LM125-.LM124
	.byte	0x18
	.byte	0x5
	.uleb128 0x13
	.byte	0x9
	.2byte	.LM126-.LM125
	.byte	0x16
	.byte	0x5
	.uleb128 0x15
	.byte	0x9
	.2byte	.LM127-.LM126
	.byte	0x18
	.byte	0x5
	.uleb128 0x13
	.byte	0x9
	.2byte	.LM128-.LM127
	.byte	0x16
	.byte	0x5
	.uleb128 0x11
	.byte	0x9
	.2byte	.LM129-.LM128
	.byte	0x18
	.byte	0x5
	.uleb128 0x13
	.byte	0x9
	.2byte	.LM130-.LM129
	.byte	0x18
	.byte	0x5
	.uleb128 0xf
	.byte	0x9
	.2byte	.LM131-.LM130
	.byte	0x15
	.byte	0x5
	.uleb128 0x11
	.byte	0x9
	.2byte	.LM132-.LM131
	.byte	0x18
	.byte	0x5
	.uleb128 0x19
	.byte	0x9
	.2byte	.LM133-.LM132
	.byte	0x18
	.byte	0x5
	.uleb128 0xf
	.byte	0x9
	.2byte	.LM134-.LM133
	.byte	0x15
	.byte	0x5
	.uleb128 0x11
	.byte	0x9
	.2byte	.LM135-.LM134
	.byte	0x1
	.byte	0x5
	.uleb128 0xa
	.byte	0x9
	.2byte	.LM136-.LM135
	.byte	0x6
	.byte	0x18
	.byte	0x5
	.uleb128 0x5
	.byte	0x9
	.2byte	.LM137-.LM136
	.byte	0x6
	.byte	0x1
	.byte	0x5
	.uleb128 0xf
	.byte	0x9
	.2byte	.LM138-.LM137
	.byte	0x6
	.byte	0x18
	.byte	0x5
	.uleb128 0x5
	.byte	0x9
	.2byte	.LM139-.LM138
	.byte	0x6
	.byte	0x1
	.byte	0x5
	.uleb128 0x9
	.byte	0x9
	.2byte	.LM140-.LM139
	.byte	0x18
	.byte	0x5
	.uleb128 0x1
	.byte	0
	.uleb128 0x5
	.byte	0x2
	.4byte	.LFE18
	.byte	0
	.uleb128 0x1
	.byte	0x1
.LELT0:
	.section	.debug_str,"MS",@progbits,1
.LASF34:
	.string	"oder_jalr"
.LASF17:
	.string	"rs2_out"
.LASF3:
	.string	"short unsigned int"
.LASF22:
	.string	"RAM_out"
.LASF18:
	.string	"rd_l"
.LASF27:
	.string	"oder_lui"
.LASF28:
	.string	"target"
.LASF33:
	.string	"oder_lw"
.LASF32:
	.string	"oder_lbu"
.LASF2:
	.string	"unsigned char"
.LASF5:
	.string	"long unsigned int"
.LASF24:
	.string	"addr"
.LASF30:
	.string	"oder_add"
.LASF20:
	.string	"imm2"
.LASF21:
	.string	"imm3"
.LASF12:
	.string	"__uint32_t"
.LASF4:
	.string	"unsigned int"
.LASF9:
	.string	"long long unsigned int"
.LASF6:
	.string	"signed char"
.LASF19:
	.string	"imm1"
.LASF14:
	.string	"long double"
.LASF8:
	.string	"long long int"
.LASF23:
	.string	"RAM_write"
.LASF11:
	.string	"char"
.LASF16:
	.string	"rs1_out"
.LASF7:
	.string	"short int"
.LASF25:
	.string	"oder_sb"
.LASF29:
	.string	"oder_addi"
.LASF13:
	.string	"uint32_t"
.LASF10:
	.string	"long int"
.LASF31:
	.ascii	"GNU C11 15.2.0 -U _FORTIFY_SOURCE -mcmodel=medany -mstrict-a"
	.ascii	"l"
	.string	"ign -mabi=ilp32e -misa-spec=20191213 -mtls-dialect=trad -march=rv32e_zicsr -g -O2 -O2 -std=gnu11 -fno-asynchronous-unwind-tables -fno-builtin -fno-stack-protector -fvisibility=hidden -fno-pic -fdata-sections -ffunction-sections -fzero-init-padding-bits=all"
.LASF15:
	.string	"_Bool"
.LASF26:
	.string	"oder_sw"
	.section	.debug_line_str,"MS",@progbits,1
.LASF0:
	.string	"/home/yanxun_shark/projects/minirvEMU/src/ALU.c"
.LASF35:
	.string	"/home/yanxun_shark/projects/minirvEMU/src"
.LASF40:
	.string	"global.h"
.LASF38:
	.string	"types.h"
.LASF37:
	.string	"ALU.c"
.LASF39:
	.string	"stdint-uintn.h"
.LASF1:
	.string	"/home/yanxun_shark/projects/minirvEMU"
.LASF36:
	.string	"/usr/riscv64-linux-gnu/include/bits"
	.ident	"GCC: (Ubuntu 15.2.0-16ubuntu1) 15.2.0"
	.section	.note.GNU-stack,"",@progbits
