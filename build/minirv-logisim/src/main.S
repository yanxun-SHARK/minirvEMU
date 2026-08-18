#include "/home/yanxun_shark/projects/ysyx-workbench/abstract-machine/tools/minirv/inst-replace.h"
	.file	"main.c"
	.option nopic
	.attribute arch, "rv32e2p0_zicsr2p0"
	.attribute unaligned_access, 0
	.attribute stack_align, 4
	.text
.Ltext0:
	.section	.rodata.main.str1.4,"aMS",@progbits,1
	.align	2
.LC0:
	.base64	"5Yid5aeL5YyW5oiQ5YqfCgA="
	.align	2
.LC1:
	.string	"rb"
	.align	2
.LC2:
	.string	"/home/yanxun_shark/projects/minirvEMU/bin/log-minirv-logisim.bin"
	.align	2
.LC3:
	.base64	"5Yid5aeL5YyW5aSx6LSlCgA="
	.align	2
.LC4:
	.base64	"5paH5Lu25omT5byA5oiQ5Yqf77yM5paH5Lu25ZCN77yaJXMKAA=="
	.align	2
.LC5:
	.base64	"5paH5Lu25omT5byA5aSx6LSl77yM5paH5Lu25ZCN77yaJXMKAA=="
	.align	2
.LC6:
	.base64	"5q2j5Zyo5Yqg6L295pWw5o2uOiAlenUg5a2X6IqCCgA="
	.align	2
.LC7:
	.base64	"5paH5Lu25YWz6Zet5oiQ5YqfCgA="
	.align	2
.LC8:
	.base64	"5pWw5o2u5Yqg6L295aSx6LSlCgA="
	.align	2
.LC9:
	.string	"add\ncode:%#08x\n"
	.align	2
.LC10:
	.string	"addi\ncode:%#08x\n"
	.align	2
.LC11:
	.string	"jalr\ncode:%#08x\n"
	.align	2
.LC12:
	.string	"lui\ncode:%#08x\n"
	.align	2
.LC13:
	.string	"lw\ncode:%#08x\n"
	.align	2
.LC14:
	.string	"lbu\ncode:%#08x\n"
	.align	2
.LC15:
	.string	"sw\ncode:%#08x\n"
	.align	2
.LC16:
	.string	"sb\ncode:%#08x\n"
	.align	2
.LC17:
	.base64	"5pyq55+l5oyH5LukIGNvZGU6JSMwOHgKAA=="
	.align	2
.LC18:
	.string	"pc: %#08x, rd[%d]=%#x\n"
	.section	.text.startup.main,"ax",@progbits
	.align	2
	.globl	main
	.hidden	main
	.type	main, @function
main:
.LFB11:
.LM1:
	.cfi_startproc
.LM2:
.LM3:
	addi	sp,sp,-16
	.cfi_def_cfa_offset 16
	li	t0,-1048576
	sw	ra,12(sp)
	sw	s0,8(sp)
	sw	s1,4(sp)
	add	sp,sp,t0
	.cfi_def_cfa_offset 1048592
	.cfi_offset 1, -4
	.cfi_offset 8, -8
	.cfi_offset 9, -12
.LM4:
	call	ioe_init
.LVL0:
.LM5:
	beq	a0,zero,.L2
.LM6:
	lla	a0,.LC0
	call	printf
.LVL1:
.LM7:
.LM8:
	lla	a1,.LC1
	lla	a0,.LC2
	call	fopen
.LVL2:
.LM9:
	lla	s0,pf
	sw	a0,0(s0)
.LM10:
	beq	a0,zero,.L42
.LM11:
	lla	a1,.LC2
	lla	a0,.LC4
	call	printf
.LVL3:
.L6:
.LM12:
.LM13:
.LM14:
.LM15:
	lw	a4,0(s0)
	beq	a4,zero,.L7
.LBB11:
.LM16:
	li	s1,1048576
	addi	a2,s1,-1
	li	a1,0
	lla	a0,ram
	call	memset
.LVL4:
.LM17:
	addi	a2,s1,-1
	li	a1,0
	lla	a0,rom
	call	memset
.LVL5:
.LM18:
.LM19:
.LM20:
	lw	a3,0(s0)
	addi	a2,s1,-1
	li	a1,1
	addi	a0,sp,4
	call	fread
.LVL6:
	mv	s1,a0
.LVL7:
.LM21:
	mv	a1,a0
	lla	a0,.LC6
	call	printf
.LVL8:
.LM22:
	mv	a2,s1
	addi	a1,sp,4
	lla	a0,ram
	call	memcpy
.LVL9:
.LM23:
	mv	a2,s1
	addi	a1,sp,4
	lla	a0,rom
	call	memcpy
.LVL10:
.LM24:
.LM25:
	lw	a0,0(s0)
	beq	a0,zero,.L8
.LM26:
	call	fclose
.LVL11:
.LM27:
	lla	a0,.LC7
	la a5, pf; sw zero, 0(a5);
.LM28:
	call	printf
.LVL12:
.L8:
.LM29:
.LBE11:
.LM30:
.LBB12:
.LM31:
.LM32:
	lla	a5,rd
	lla	a4,rd+128
.LVL13:
.L9:
.LM33:
.LM34:
	sw	zero,0(a5)
.LM35:
.LM36:
	addi	a5,a5,4
	bne	a4,a5,.L9
.LBE12:
.LM37:
.LM38:
	la a5, pc4; sw zero, 0(a5);
.LM39:
.LM40:
	la a5, state; sw zero, 0(a5);
	lla	s1,pc4
.LVL14:
.LM41:
	lla	s0,state
.L31:
.LM42:
.LM43:
.LM44:
.LM45:
.LM46:
.LVL15:
.LM47:
	lw	a0,0(s1)
	lla	a1,code
	call	ROM_reg
.LVL16:
.LM48:
.LM49:
	la a0, code; lw a0, 0(a0);
	lla	a1,state
.LM50:
	la a5, state; sw zero, 0(a5);
.LM51:
	call	decode_instruction
.LVL17:
.LM52:
	lw	a5,0(s0)
	li	a4,8
	bgtu	a5,a4,.L10
	lla	a4,.L12
	slli	a5,a5,2
	add	a5,a4,a5
	lw	a5,0(a5)
	add	a5,a4,a5
	jr	a5
	.section	.rodata.main,"a",@progbits
	.align	2
	.align	2
.L12:
	.word	.L10-.L12
	.word	.L19-.L12
	.word	.L18-.L12
	.word	.L17-.L12
	.word	.L16-.L12
	.word	.L15-.L12
	.word	.L14-.L12
	.word	.L13-.L12
	.word	.L11-.L12
	.section	.text.startup.main
.L11:
.LM53:
	call	oder_sb
.LVL18:
.LM54:
	la a1, code; lw a1, 0(a1);
	lla	a0,.LC16
	call	printf
.LVL19:
.LM55:
.L20:
.LM56:
.LM57:
	lw	a5,0(s0)
.LM58:
	li	a4,7
	beq	a5,a4,.L43
.L21:
.LM59:
.LM60:
	li	a4,8
	beq	a5,a4,.L44
.LM61:
.LM62:
	li	a4,5
	beq	a5,a4,.L45
.LM63:
.LM64:
	li	a4,6
	beq	a5,a4,.L29
.L39:
.LM65:
	la a2, rd_l; lw a2, 0(a2);
	lla	a4,rd
	slli	a5,a2,2
	add	a5,a4,a5
	lw	a3,0(a5)
.L23:
.LM66:
	lw	a1,0(s1)
	lla	a0,.LC18
	call	printf
.LVL20:
.LM67:
.LM68:
	j	.L31
.L13:
.LM69:
	call	oder_sw
.LVL21:
.LM70:
	la a1, code; lw a1, 0(a1);
	lla	a0,.LC15
	call	printf
.LVL22:
.LM71:
.LM72:
.LM73:
	lw	a5,0(s0)
.LM74:
	li	a4,7
	bne	a5,a4,.L21
.L43:
.LM75:
.LM76:
	la a0, addr; lw a0, 0(a0);
.LM77:
	li	a5,268435456
.LM78:
	la a2, RAM_write; lw a2, 0(a2);
.LM79:
	beq	a0,a5,.L38
.LM80:
.LM81:
	li	a5,-536870912
	add	a5,a0,a5
.LM82:
	li	a4,262144
	bgtu	a5,a4,.L24
.LBB13:
.LM83:
.LM84:
	srli	a3,a5,2
.LM85:
	srli	a5,a5,10
.LM86:
	andi	a5,a5,255
.LBB14:
.LM87:
	sw	a5,8(sp)
.LBE14:
.LM88:
	la a4, y; sw a5, 0(a4);
.LM89:
	la a5, idx; sw a3, 0(a5);
.LM90:
.LM91:
	andi	a4,a3,255
.LBB15:
.LM92:
	li	a5,1
.LBE15:
.LM93:
	addi	a1,sp,4
.LBB16:
.LM94:
	sw	sp,8(a1)
	sw	a4,0(a1)
	sw	a5,12(a1)
	sw	a5,16(a1)
	sw	zero,20(a1)
	li	a0,11
.LBE16:
.LM95:
	sw	a2,-4(a1)
.LM96:
	la a3, x; sw a4, 0(a3);
.LM97:
.LM98:
.LM99:
.LBB17:
.LM100:
.LM101:
	call	ioe_write
.LVL23:
.LBE17:
.LM102:
.LBB18:
.LM103:
	li	a5,1
	sw	zero,24(sp)
	addi	a1,sp,4
	li	a0,11
	sw	zero,0(a1)
	sw	zero,4(a1)
	sw	zero,8(a1)
	sw	zero,12(a1)
	sw	zero,16(a1)
	sb	a5,20(a1)
.LM104:
	call	ioe_write
.LVL24:
	j	.L39
.L14:
.LBE18:
.LBE13:
.LM105:
	call	oder_lbu
.LVL25:
.LM106:
	la a1, code; lw a1, 0(a1);
	lla	a0,.LC14
	call	printf
.LVL26:
.LM107:
.LM108:
	j	.L20
.L15:
.LM109:
	call	oder_lw
.LVL27:
.LM110:
	la a1, code; lw a1, 0(a1);
	lla	a0,.LC13
	call	printf
.LVL28:
.LM111:
.LM112:
	j	.L20
.L16:
.LM113:
	call	oder_lui
.LVL29:
.LM114:
	la a1, code; lw a1, 0(a1);
	lla	a0,.LC12
	call	printf
.LVL30:
.LM115:
.LM116:
	j	.L20
.L17:
.LM117:
	call	oder_jalr
.LVL31:
.LM118:
	la a1, code; lw a1, 0(a1);
	lla	a0,.LC11
	call	printf
.LVL32:
.LM119:
.LM120:
	j	.L20
.L18:
.LM121:
	call	oder_addi
.LVL33:
.LM122:
	la a1, code; lw a1, 0(a1);
	lla	a0,.LC10
	call	printf
.LVL34:
.LM123:
.LM124:
	j	.L20
.L19:
.LM125:
	call	oder_add
.LVL35:
.LM126:
	la a1, code; lw a1, 0(a1);
	lla	a0,.LC9
	call	printf
.LVL36:
.LM127:
.LM128:
	j	.L20
.L44:
.LM129:
.LM130:
	la a0, addr; lw a0, 0(a0);
.LM131:
	li	a5,268435456
.LM132:
	la a2, RAM_write; lw a2, 0(a2);
.LM133:
	beq	a0,a5,.L38
.LM134:
.LVL37:
.LM135:
.LM136:
	li	a3,3
	lla	a1,RAM_out
	call	RAM_reg
.LVL38:
.LM137:
	j	.L39
.LVL39:
.L38:
.LM138:
.LBB19:
.LBI19:
.LM139:
.LBB20:
.LM140:
.LM141:
	la a1, stdout; lw a1, 0(a1);
	andi	a0,a2,0xff
	call	putc
.LVL40:
.LM142:
.LBE20:
.LBE19:
.LM143:
	la a0, stdout; lw a0, 0(a0);
	call	fflush
.LVL41:
	j	.L39
.L24:
.LM144:
.LVL42:
.LM145:
.LM146:
	li	a3,1
	lla	a1,RAM_out
	call	RAM_reg
.LVL43:
.LM147:
	j	.L39
.LVL44:
.L10:
.LM148:
	la a1, code; lw a1, 0(a1);
	lla	a0,.LC17
	call	printf
.LVL45:
.LM149:
.LM150:
	j	.L20
.L45:
.LM151:
.LVL46:
.LM152:
.LM153:
.LM154:
	la a0, addr; lw a0, 0(a0);
.LM155:
	li	a2,0
	li	a3,0
	andi	a0,a0,-4
.LVL47:
.LM156:
	lla	a1,RAM_out
	call	RAM_reg
.LVL48:
.LM157:
.LM158:
	la a2, rd_l; lw a2, 0(a2);
.LM159:
	beq	a2,zero,.L40
.LVL49:
.L30:
.LM160:
.LM161:
	la a3, RAM_out; lw a3, 0(a3);
	slli	a5,a2,2
	lla	a4,rd
	add	a5,a4,a5
	sw	a3,0(a5)
	j	.L23
.L29:
.LM162:
.LVL50:
.LM163:
.LM164:
	la a0, addr; lw a0, 0(a0);
	li	a2,0
	li	a3,2
	lla	a1,RAM_out
	call	RAM_reg
.LVL51:
.LM165:
.LM166:
	la a2, rd_l; lw a2, 0(a2);
.LM167:
	bne	a2,zero,.L30
.LVL52:
.L40:
.LM168:
	la a3, rd; lw a3, 0(a3);
	j	.L23
.LVL53:
.L2:
.LM169:
	lla	a0,.LC3
	call	printf
.LVL54:
.LM170:
.L5:
.LM171:
	li	t0,1048576
	add	sp,sp,t0
	.cfi_remember_state
	.cfi_def_cfa_offset 16
	lw	ra,12(sp)
	.cfi_restore 1
	lw	s0,8(sp)
	.cfi_restore 8
	lw	s1,4(sp)
	.cfi_restore 9
	li	a0,-1
	addi	sp,sp,16
	.cfi_def_cfa_offset 0
	jr	ra
.L7:
	.cfi_restore_state
.LM172:
	lla	a0,.LC8
	call	printf
.LVL55:
.LM173:
.LM174:
	j	.L5
.L42:
.LM175:
	lla	a1,.LC2
	lla	a0,.LC5
	call	printf
.LVL56:
	j	.L6
	.cfi_endproc
.LFE11:
	.size	main, .-main
	.hidden	pf
	.globl	pf
	.section	.sbss.pf,"aw",@nobits
	.align	2
	.type	pf, @object
	.size	pf, 4
pf:
	.zero	4
	.text
.Letext0:
	.section	.debug_info,"",@progbits
.Ldebug_info0:
	.4byte	0xac3
	.2byte	0x5
	.byte	0x1
	.byte	0x4
	.4byte	.Ldebug_abbrev0
	.uleb128 0x1b
	.4byte	.LASF95
	.byte	0x1d
	.4byte	.LASF0
	.4byte	.LASF1
	.4byte	.LLRL7
	.4byte	0
	.4byte	.Ldebug_line0
	.uleb128 0x8
	.4byte	.LASF7
	.byte	0x3
	.byte	0xe5
	.byte	0x17
	.4byte	0x32
	.uleb128 0x6
	.byte	0x4
	.byte	0x7
	.4byte	.LASF2
	.uleb128 0x6
	.byte	0x1
	.byte	0x8
	.4byte	.LASF3
	.uleb128 0x6
	.byte	0x2
	.byte	0x7
	.4byte	.LASF4
	.uleb128 0x6
	.byte	0x4
	.byte	0x7
	.4byte	.LASF5
	.uleb128 0x6
	.byte	0x1
	.byte	0x6
	.4byte	.LASF6
	.uleb128 0x8
	.4byte	.LASF8
	.byte	0x4
	.byte	0x26
	.byte	0x17
	.4byte	0x39
	.uleb128 0x6
	.byte	0x2
	.byte	0x5
	.4byte	.LASF9
	.uleb128 0x1c
	.byte	0x4
	.byte	0x5
	.string	"int"
	.uleb128 0x8
	.4byte	.LASF10
	.byte	0x4
	.byte	0x2a
	.byte	0x16
	.4byte	0x32
	.uleb128 0x8
	.4byte	.LASF11
	.byte	0x4
	.byte	0x2f
	.byte	0x2c
	.4byte	0x87
	.uleb128 0x6
	.byte	0x8
	.byte	0x5
	.4byte	.LASF12
	.uleb128 0x8
	.4byte	.LASF13
	.byte	0x4
	.byte	0x30
	.byte	0x2e
	.4byte	0x9a
	.uleb128 0x6
	.byte	0x8
	.byte	0x7
	.4byte	.LASF14
	.uleb128 0x8
	.4byte	.LASF15
	.byte	0x4
	.byte	0x98
	.byte	0x19
	.4byte	0x7b
	.uleb128 0x8
	.4byte	.LASF16
	.byte	0x4
	.byte	0x99
	.byte	0x1b
	.4byte	0x7b
	.uleb128 0x6
	.byte	0x4
	.byte	0x5
	.4byte	.LASF17
	.uleb128 0x1d
	.byte	0x4
	.uleb128 0xe
	.4byte	0xc0
	.uleb128 0x7
	.4byte	0xcc
	.uleb128 0x6
	.byte	0x1
	.byte	0x8
	.4byte	.LASF18
	.uleb128 0x1e
	.4byte	0xcc
	.uleb128 0x1f
	.4byte	.LASF96
	.byte	0x98
	.byte	0x5
	.byte	0x33
	.byte	0x8
	.4byte	0x288
	.uleb128 0x2
	.4byte	.LASF19
	.byte	0x5
	.byte	0x35
	.byte	0x7
	.4byte	0x68
	.byte	0
	.uleb128 0x2
	.4byte	.LASF20
	.byte	0x5
	.byte	0x38
	.byte	0x9
	.4byte	0xc7
	.byte	0x4
	.uleb128 0x2
	.4byte	.LASF21
	.byte	0x5
	.byte	0x39
	.byte	0x9
	.4byte	0xc7
	.byte	0x8
	.uleb128 0x2
	.4byte	.LASF22
	.byte	0x5
	.byte	0x3a
	.byte	0x9
	.4byte	0xc7
	.byte	0xc
	.uleb128 0x2
	.4byte	.LASF23
	.byte	0x5
	.byte	0x3b
	.byte	0x9
	.4byte	0xc7
	.byte	0x10
	.uleb128 0x2
	.4byte	.LASF24
	.byte	0x5
	.byte	0x3c
	.byte	0x9
	.4byte	0xc7
	.byte	0x14
	.uleb128 0x2
	.4byte	.LASF25
	.byte	0x5
	.byte	0x3d
	.byte	0x9
	.4byte	0xc7
	.byte	0x18
	.uleb128 0x2
	.4byte	.LASF26
	.byte	0x5
	.byte	0x3e
	.byte	0x9
	.4byte	0xc7
	.byte	0x1c
	.uleb128 0x2
	.4byte	.LASF27
	.byte	0x5
	.byte	0x3f
	.byte	0x9
	.4byte	0xc7
	.byte	0x20
	.uleb128 0x2
	.4byte	.LASF28
	.byte	0x5
	.byte	0x42
	.byte	0x9
	.4byte	0xc7
	.byte	0x24
	.uleb128 0x2
	.4byte	.LASF29
	.byte	0x5
	.byte	0x43
	.byte	0x9
	.4byte	0xc7
	.byte	0x28
	.uleb128 0x2
	.4byte	.LASF30
	.byte	0x5
	.byte	0x44
	.byte	0x9
	.4byte	0xc7
	.byte	0x2c
	.uleb128 0x2
	.4byte	.LASF31
	.byte	0x5
	.byte	0x46
	.byte	0x16
	.4byte	0x2a1
	.byte	0x30
	.uleb128 0x2
	.4byte	.LASF32
	.byte	0x5
	.byte	0x48
	.byte	0x14
	.4byte	0x2a6
	.byte	0x34
	.uleb128 0x2
	.4byte	.LASF33
	.byte	0x5
	.byte	0x4a
	.byte	0x7
	.4byte	0x68
	.byte	0x38
	.uleb128 0x20
	.4byte	.LASF97
	.byte	0x5
	.byte	0x4b
	.byte	0x7
	.4byte	0x68
	.byte	0x18
	.2byte	0x1e0
	.uleb128 0x2
	.4byte	.LASF34
	.byte	0x5
	.byte	0x4d
	.byte	0x8
	.4byte	0x2ab
	.byte	0x3f
	.uleb128 0x2
	.4byte	.LASF35
	.byte	0x5
	.byte	0x4e
	.byte	0xb
	.4byte	0xa1
	.byte	0x40
	.uleb128 0x2
	.4byte	.LASF36
	.byte	0x5
	.byte	0x51
	.byte	0x12
	.4byte	0x40
	.byte	0x48
	.uleb128 0x2
	.4byte	.LASF37
	.byte	0x5
	.byte	0x52
	.byte	0xf
	.4byte	0x4e
	.byte	0x4a
	.uleb128 0x2
	.4byte	.LASF38
	.byte	0x5
	.byte	0x53
	.byte	0x8
	.4byte	0x2ab
	.byte	0x4b
	.uleb128 0x2
	.4byte	.LASF39
	.byte	0x5
	.byte	0x55
	.byte	0xf
	.4byte	0x2bb
	.byte	0x4c
	.uleb128 0x2
	.4byte	.LASF40
	.byte	0x5
	.byte	0x5d
	.byte	0xd
	.4byte	0xad
	.byte	0x50
	.uleb128 0x2
	.4byte	.LASF41
	.byte	0x5
	.byte	0x5f
	.byte	0x17
	.4byte	0x2c5
	.byte	0x58
	.uleb128 0x2
	.4byte	.LASF42
	.byte	0x5
	.byte	0x60
	.byte	0x19
	.4byte	0x2cf
	.byte	0x5c
	.uleb128 0x2
	.4byte	.LASF43
	.byte	0x5
	.byte	0x61
	.byte	0x14
	.4byte	0x2a6
	.byte	0x60
	.uleb128 0x2
	.4byte	.LASF44
	.byte	0x5
	.byte	0x62
	.byte	0x9
	.4byte	0xc0
	.byte	0x64
	.uleb128 0x2
	.4byte	.LASF45
	.byte	0x5
	.byte	0x63
	.byte	0x15
	.4byte	0x2d4
	.byte	0x68
	.uleb128 0x2
	.4byte	.LASF46
	.byte	0x5
	.byte	0x64
	.byte	0x7
	.4byte	0x68
	.byte	0x6c
	.uleb128 0x2
	.4byte	.LASF47
	.byte	0x5
	.byte	0x68
	.byte	0xe
	.4byte	0x8e
	.byte	0x70
	.uleb128 0x2
	.4byte	.LASF48
	.byte	0x5
	.byte	0x6a
	.byte	0x7
	.4byte	0x68
	.byte	0x78
	.uleb128 0x2
	.4byte	.LASF49
	.byte	0x5
	.byte	0x6d
	.byte	0x8
	.4byte	0x2d9
	.byte	0x7c
	.byte	0
	.uleb128 0x8
	.4byte	.LASF50
	.byte	0x6
	.byte	0x7
	.byte	0x19
	.4byte	0xd8
	.uleb128 0x21
	.4byte	.LASF98
	.byte	0x5
	.byte	0x2d
	.byte	0xe
	.uleb128 0x15
	.4byte	.LASF51
	.uleb128 0x7
	.4byte	0x29c
	.uleb128 0x7
	.4byte	0xd8
	.uleb128 0xd
	.4byte	0xcc
	.4byte	0x2bb
	.uleb128 0x16
	.4byte	0x32
	.byte	0
	.byte	0
	.uleb128 0x7
	.4byte	0x294
	.uleb128 0x15
	.4byte	.LASF52
	.uleb128 0x7
	.4byte	0x2c0
	.uleb128 0x15
	.4byte	.LASF53
	.uleb128 0x7
	.4byte	0x2ca
	.uleb128 0x7
	.4byte	0x2a6
	.uleb128 0xd
	.4byte	0xcc
	.4byte	0x2e9
	.uleb128 0x16
	.4byte	0x32
	.byte	0x1b
	.byte	0
	.uleb128 0x7
	.4byte	0xd3
	.uleb128 0xe
	.4byte	0x2e9
	.uleb128 0x7
	.4byte	0x288
	.uleb128 0xe
	.4byte	0x2f3
	.uleb128 0xc
	.4byte	.LASF56
	.byte	0x9
	.byte	0x9a
	.byte	0xe
	.4byte	0x2f3
	.uleb128 0x8
	.4byte	.LASF54
	.byte	0x7
	.byte	0x18
	.byte	0x13
	.4byte	0x55
	.uleb128 0x8
	.4byte	.LASF55
	.byte	0x7
	.byte	0x1a
	.byte	0x14
	.4byte	0x6f
	.uleb128 0xa
	.string	"pf"
	.byte	0xb
	.byte	0x7
	.byte	0xe
	.4byte	0x2f3
	.uleb128 0x6
	.byte	0x10
	.byte	0x4
	.4byte	.LASF57
	.uleb128 0x6
	.byte	0x1
	.byte	0x2
	.4byte	.LASF58
	.uleb128 0x22
	.byte	0x7
	.byte	0x4
	.4byte	0x32
	.byte	0x8
	.byte	0x14
	.byte	0x1
	.4byte	0x34f
	.uleb128 0x23
	.4byte	.LASF99
	.byte	0xb
	.byte	0
	.uleb128 0x24
	.byte	0x18
	.byte	0x8
	.byte	0x14
	.byte	0x1
	.4byte	0x393
	.uleb128 0xf
	.string	"x"
	.4byte	0x68
	.byte	0
	.uleb128 0xf
	.string	"y"
	.4byte	0x68
	.byte	0x4
	.uleb128 0x2
	.4byte	.LASF59
	.byte	0x8
	.byte	0x14
	.byte	0x1
	.4byte	0xc0
	.byte	0x8
	.uleb128 0xf
	.string	"w"
	.4byte	0x68
	.byte	0xc
	.uleb128 0xf
	.string	"h"
	.4byte	0x68
	.byte	0x10
	.uleb128 0x2
	.4byte	.LASF60
	.byte	0x8
	.byte	0x14
	.byte	0x1
	.4byte	0x333
	.byte	0x14
	.byte	0
	.uleb128 0x8
	.4byte	.LASF61
	.byte	0x8
	.byte	0x14
	.byte	0x1
	.4byte	0x34f
	.uleb128 0xc
	.4byte	.LASF62
	.byte	0xa
	.byte	0xd
	.byte	0x11
	.4byte	0x315
	.uleb128 0xc
	.4byte	.LASF63
	.byte	0xa
	.byte	0x10
	.byte	0xc
	.4byte	0x68
	.uleb128 0xd
	.4byte	0x315
	.4byte	0x3c7
	.uleb128 0x16
	.4byte	0x32
	.byte	0x1f
	.byte	0
	.uleb128 0xa
	.string	"rd"
	.byte	0xa
	.byte	0x12
	.byte	0x11
	.4byte	0x3b7
	.uleb128 0xc
	.4byte	.LASF64
	.byte	0xa
	.byte	0x17
	.byte	0x11
	.4byte	0x315
	.uleb128 0xc
	.4byte	.LASF65
	.byte	0xa
	.byte	0x1b
	.byte	0x11
	.4byte	0x315
	.uleb128 0xc
	.4byte	.LASF66
	.byte	0xa
	.byte	0x1c
	.byte	0x11
	.4byte	0x315
	.uleb128 0xc
	.4byte	.LASF67
	.byte	0xa
	.byte	0x1d
	.byte	0x11
	.4byte	0x315
	.uleb128 0xa
	.string	"pc4"
	.byte	0xa
	.byte	0x1e
	.byte	0x11
	.4byte	0x315
	.uleb128 0xa
	.string	"idx"
	.byte	0xa
	.byte	0x20
	.byte	0x11
	.4byte	0x315
	.uleb128 0xa
	.string	"x"
	.byte	0xa
	.byte	0x22
	.byte	0xc
	.4byte	0x68
	.uleb128 0xa
	.string	"y"
	.byte	0xa
	.byte	0x23
	.byte	0xc
	.4byte	0x68
	.uleb128 0xd
	.4byte	0x39
	.4byte	0x43d
	.uleb128 0x19
	.4byte	0x32
	.byte	0
	.uleb128 0xa
	.string	"ram"
	.byte	0xa
	.byte	0x25
	.byte	0x16
	.4byte	0x42e
	.uleb128 0xa
	.string	"rom"
	.byte	0xa
	.byte	0x26
	.byte	0x16
	.4byte	0x42e
	.uleb128 0x25
	.4byte	0x321
	.byte	0x1
	.byte	0xa
	.byte	0x7
	.uleb128 0x5
	.byte	0x3
	.4byte	pf
	.uleb128 0x10
	.4byte	.LASF70
	.2byte	0x268
	.byte	0xc
	.4byte	0x68
	.4byte	0x47e
	.uleb128 0x3
	.4byte	0x68
	.uleb128 0x3
	.4byte	0x2f3
	.byte	0
	.uleb128 0x11
	.4byte	.LASF68
	.byte	0xc
	.byte	0x11
	.byte	0x6
	.4byte	0x49f
	.uleb128 0x3
	.4byte	0x315
	.uleb128 0x3
	.4byte	0x49f
	.uleb128 0x3
	.4byte	0x315
	.uleb128 0x3
	.4byte	0x68
	.byte	0
	.uleb128 0x7
	.4byte	0x315
	.uleb128 0x11
	.4byte	.LASF69
	.byte	0xd
	.byte	0x36
	.byte	0xa
	.4byte	0x4bb
	.uleb128 0x3
	.4byte	0x68
	.uleb128 0x3
	.4byte	0xc0
	.byte	0
	.uleb128 0x12
	.4byte	.LASF71
	.byte	0x9
	.byte	0xf3
	.byte	0xc
	.4byte	0x68
	.4byte	0x4d1
	.uleb128 0x3
	.4byte	0x2f3
	.byte	0
	.uleb128 0xb
	.4byte	.LASF72
	.byte	0xd
	.4byte	0x4dd
	.uleb128 0x9
	.byte	0
	.uleb128 0xb
	.4byte	.LASF73
	.byte	0xc
	.4byte	0x4e9
	.uleb128 0x9
	.byte	0
	.uleb128 0xb
	.4byte	.LASF74
	.byte	0xb
	.4byte	0x4f5
	.uleb128 0x9
	.byte	0
	.uleb128 0xb
	.4byte	.LASF75
	.byte	0xa
	.4byte	0x501
	.uleb128 0x9
	.byte	0
	.uleb128 0xb
	.4byte	.LASF76
	.byte	0x9
	.4byte	0x50d
	.uleb128 0x9
	.byte	0
	.uleb128 0xb
	.4byte	.LASF77
	.byte	0x8
	.4byte	0x519
	.uleb128 0x9
	.byte	0
	.uleb128 0xb
	.4byte	.LASF78
	.byte	0x7
	.4byte	0x525
	.uleb128 0x9
	.byte	0
	.uleb128 0xb
	.4byte	.LASF79
	.byte	0x6
	.4byte	0x531
	.uleb128 0x9
	.byte	0
	.uleb128 0x11
	.4byte	.LASF80
	.byte	0xf
	.byte	0x10
	.byte	0x6
	.4byte	0x548
	.uleb128 0x3
	.4byte	0x315
	.uleb128 0x3
	.4byte	0x548
	.byte	0
	.uleb128 0x7
	.4byte	0x68
	.uleb128 0x11
	.4byte	.LASF81
	.byte	0xc
	.byte	0x15
	.byte	0x6
	.4byte	0x564
	.uleb128 0x3
	.4byte	0x315
	.uleb128 0x3
	.4byte	0x49f
	.byte	0
	.uleb128 0x12
	.4byte	.LASF82
	.byte	0x9
	.byte	0xbf
	.byte	0xc
	.4byte	0x68
	.4byte	0x57a
	.uleb128 0x3
	.4byte	0x2f3
	.byte	0
	.uleb128 0x12
	.4byte	.LASF83
	.byte	0x10
	.byte	0x2f
	.byte	0xe
	.4byte	0xc0
	.4byte	0x59a
	.uleb128 0x3
	.4byte	0xc2
	.uleb128 0x3
	.4byte	0x59f
	.uleb128 0x3
	.4byte	0x26
	.byte	0
	.uleb128 0x7
	.4byte	0x5a4
	.uleb128 0xe
	.4byte	0x59a
	.uleb128 0x26
	.uleb128 0x10
	.4byte	.LASF84
	.2byte	0x2dc
	.byte	0xf
	.4byte	0x26
	.4byte	0x5ca
	.uleb128 0x3
	.4byte	0xc2
	.uleb128 0x3
	.4byte	0x26
	.uleb128 0x3
	.4byte	0x26
	.uleb128 0x3
	.4byte	0x2f8
	.byte	0
	.uleb128 0x12
	.4byte	.LASF85
	.byte	0x10
	.byte	0x41
	.byte	0xe
	.4byte	0xc0
	.4byte	0x5ea
	.uleb128 0x3
	.4byte	0xc0
	.uleb128 0x3
	.4byte	0x68
	.uleb128 0x3
	.4byte	0x26
	.byte	0
	.uleb128 0x10
	.4byte	.LASF86
	.2byte	0x10f
	.byte	0xe
	.4byte	0x2f3
	.4byte	0x605
	.uleb128 0x3
	.4byte	0x2ee
	.uleb128 0x3
	.4byte	0x2ee
	.byte	0
	.uleb128 0x10
	.4byte	.LASF87
	.2byte	0x172
	.byte	0xc
	.4byte	0x68
	.4byte	0x61c
	.uleb128 0x3
	.4byte	0x2ee
	.uleb128 0x9
	.byte	0
	.uleb128 0x27
	.4byte	.LASF100
	.byte	0xd
	.byte	0x34
	.byte	0xa
	.4byte	0x333
	.uleb128 0x28
	.4byte	.LASF101
	.byte	0x1
	.byte	0xc
	.byte	0x5
	.4byte	0x68
	.4byte	.LFB11
	.4byte	.LFE11-.LFB11
	.uleb128 0x1
	.byte	0x9c
	.4byte	0xa9d
	.uleb128 0x17
	.4byte	.LASF88
	.byte	0x2c
	.byte	0xe
	.4byte	0x315
	.4byte	.LLST0
	.4byte	.LVUS0
	.uleb128 0x17
	.4byte	.LASF89
	.byte	0x2d
	.byte	0xe
	.4byte	0x315
	.4byte	.LLST1
	.4byte	.LVUS1
	.uleb128 0x1a
	.string	"sel"
	.byte	0x2e
	.byte	0x9
	.4byte	0x68
	.4byte	.LLST2
	.4byte	.LVUS2
	.uleb128 0x18
	.4byte	.LBB11
	.4byte	.LBE11-.LBB11
	.4byte	0x774
	.uleb128 0x13
	.4byte	.LASF91
	.byte	0x1b
	.byte	0x11
	.4byte	0xa9d
	.uleb128 0x5
	.byte	0x91
	.sleb128 -1048588
	.uleb128 0x17
	.4byte	.LASF90
	.byte	0x1c
	.byte	0x10
	.4byte	0x26
	.4byte	.LLST3
	.4byte	.LVUS3
	.uleb128 0x4
	.4byte	.LVL4
	.4byte	0x5ca
	.4byte	0x6c5
	.uleb128 0x1
	.uleb128 0x1
	.byte	0x5b
	.uleb128 0x1
	.byte	0x30
	.uleb128 0x1
	.uleb128 0x1
	.byte	0x5c
	.uleb128 0x2
	.byte	0x79
	.sleb128 -1
	.byte	0
	.uleb128 0x4
	.4byte	.LVL5
	.4byte	0x5ca
	.4byte	0x6de
	.uleb128 0x1
	.uleb128 0x1
	.byte	0x5b
	.uleb128 0x1
	.byte	0x30
	.uleb128 0x1
	.uleb128 0x1
	.byte	0x5c
	.uleb128 0x2
	.byte	0x79
	.sleb128 -1
	.byte	0
	.uleb128 0x4
	.4byte	.LVL6
	.4byte	0x5a5
	.4byte	0x700
	.uleb128 0x1
	.uleb128 0x1
	.byte	0x5a
	.uleb128 0x5
	.byte	0x91
	.sleb128 -1048588
	.uleb128 0x1
	.uleb128 0x1
	.byte	0x5b
	.uleb128 0x1
	.byte	0x31
	.uleb128 0x1
	.uleb128 0x1
	.byte	0x5c
	.uleb128 0x2
	.byte	0x79
	.sleb128 -1
	.byte	0
	.uleb128 0x4
	.4byte	.LVL8
	.4byte	0x605
	.4byte	0x71d
	.uleb128 0x1
	.uleb128 0x1
	.byte	0x5a
	.uleb128 0x5
	.byte	0x3
	.4byte	.LC6
	.uleb128 0x1
	.uleb128 0x1
	.byte	0x5b
	.uleb128 0x2
	.byte	0x79
	.sleb128 0
	.byte	0
	.uleb128 0x4
	.4byte	.LVL9
	.4byte	0x57a
	.4byte	0x73a
	.uleb128 0x1
	.uleb128 0x1
	.byte	0x5b
	.uleb128 0x5
	.byte	0x91
	.sleb128 -1048588
	.uleb128 0x1
	.uleb128 0x1
	.byte	0x5c
	.uleb128 0x2
	.byte	0x79
	.sleb128 0
	.byte	0
	.uleb128 0x4
	.4byte	.LVL10
	.4byte	0x57a
	.4byte	0x757
	.uleb128 0x1
	.uleb128 0x1
	.byte	0x5b
	.uleb128 0x5
	.byte	0x91
	.sleb128 -1048588
	.uleb128 0x1
	.uleb128 0x1
	.byte	0x5c
	.uleb128 0x2
	.byte	0x79
	.sleb128 0
	.byte	0
	.uleb128 0x5
	.4byte	.LVL11
	.4byte	0x564
	.uleb128 0x14
	.4byte	.LVL12
	.4byte	0x605
	.uleb128 0x1
	.uleb128 0x1
	.byte	0x5a
	.uleb128 0x5
	.byte	0x3
	.4byte	.LC7
	.byte	0
	.byte	0
	.uleb128 0x18
	.4byte	.LBB12
	.4byte	.LBE12-.LBB12
	.4byte	0x793
	.uleb128 0x1a
	.string	"i"
	.byte	0x28
	.byte	0xe
	.4byte	0x68
	.4byte	.LLST4
	.4byte	.LVUS4
	.byte	0
	.uleb128 0x18
	.4byte	.LBB13
	.4byte	.LBE13-.LBB13
	.4byte	0x818
	.uleb128 0x13
	.4byte	.LASF92
	.byte	0x4e
	.byte	0x1a
	.4byte	0x315
	.uleb128 0x5
	.byte	0x91
	.sleb128 -1048592
	.uleb128 0x29
	.4byte	.LLRL5
	.4byte	0x7e4
	.uleb128 0x13
	.4byte	.LASF93
	.byte	0x4f
	.byte	0x11
	.4byte	0x393
	.uleb128 0x5
	.byte	0x91
	.sleb128 -1048588
	.uleb128 0x14
	.4byte	.LVL23
	.4byte	0x4a4
	.uleb128 0x1
	.uleb128 0x1
	.byte	0x5a
	.uleb128 0x1
	.byte	0x3b
	.uleb128 0x1
	.uleb128 0x1
	.byte	0x5b
	.uleb128 0x5
	.byte	0x91
	.sleb128 -1048588
	.byte	0
	.byte	0
	.uleb128 0x2a
	.4byte	.LBB18
	.4byte	.LBE18-.LBB18
	.uleb128 0x13
	.4byte	.LASF93
	.byte	0x50
	.byte	0x11
	.4byte	0x393
	.uleb128 0x5
	.byte	0x91
	.sleb128 -1048588
	.uleb128 0x14
	.4byte	.LVL24
	.4byte	0x4a4
	.uleb128 0x1
	.uleb128 0x1
	.byte	0x5a
	.uleb128 0x1
	.byte	0x3b
	.uleb128 0x1
	.uleb128 0x1
	.byte	0x5b
	.uleb128 0x5
	.byte	0x91
	.sleb128 -1048588
	.byte	0
	.byte	0
	.byte	0
	.uleb128 0x2b
	.4byte	0xaac
	.4byte	.LBI19
	.byte	0x8a
	.4byte	.LBB19
	.4byte	.LBE19-.LBB19
	.byte	0x1
	.byte	0x59
	.byte	0x11
	.4byte	0x848
	.uleb128 0x2c
	.4byte	0xab9
	.4byte	.LLST6
	.4byte	.LVUS6
	.uleb128 0x5
	.4byte	.LVL40
	.4byte	0x463
	.byte	0
	.uleb128 0x5
	.4byte	.LVL0
	.4byte	0x61c
	.uleb128 0x4
	.4byte	.LVL1
	.4byte	0x605
	.4byte	0x868
	.uleb128 0x1
	.uleb128 0x1
	.byte	0x5a
	.uleb128 0x5
	.byte	0x3
	.4byte	.LC0
	.byte	0
	.uleb128 0x4
	.4byte	.LVL2
	.4byte	0x5ea
	.4byte	0x888
	.uleb128 0x1
	.uleb128 0x1
	.byte	0x5a
	.uleb128 0x5
	.byte	0x3
	.4byte	.LC2
	.uleb128 0x1
	.uleb128 0x1
	.byte	0x5b
	.uleb128 0x5
	.byte	0x3
	.4byte	.LC1
	.byte	0
	.uleb128 0x4
	.4byte	.LVL3
	.4byte	0x605
	.4byte	0x8a8
	.uleb128 0x1
	.uleb128 0x1
	.byte	0x5a
	.uleb128 0x5
	.byte	0x3
	.4byte	.LC4
	.uleb128 0x1
	.uleb128 0x1
	.byte	0x5b
	.uleb128 0x5
	.byte	0x3
	.4byte	.LC2
	.byte	0
	.uleb128 0x5
	.4byte	.LVL16
	.4byte	0x54d
	.uleb128 0x4
	.4byte	.LVL17
	.4byte	0x531
	.4byte	0x8c5
	.uleb128 0x1
	.uleb128 0x1
	.byte	0x5b
	.uleb128 0x2
	.byte	0x78
	.sleb128 0
	.byte	0
	.uleb128 0x5
	.4byte	.LVL18
	.4byte	0x4d1
	.uleb128 0x4
	.4byte	.LVL19
	.4byte	0x605
	.4byte	0x8e5
	.uleb128 0x1
	.uleb128 0x1
	.byte	0x5a
	.uleb128 0x5
	.byte	0x3
	.4byte	.LC16
	.byte	0
	.uleb128 0x4
	.4byte	.LVL20
	.4byte	0x605
	.4byte	0x8fc
	.uleb128 0x1
	.uleb128 0x1
	.byte	0x5a
	.uleb128 0x5
	.byte	0x3
	.4byte	.LC18
	.byte	0
	.uleb128 0x5
	.4byte	.LVL21
	.4byte	0x4dd
	.uleb128 0x4
	.4byte	.LVL22
	.4byte	0x605
	.4byte	0x91c
	.uleb128 0x1
	.uleb128 0x1
	.byte	0x5a
	.uleb128 0x5
	.byte	0x3
	.4byte	.LC15
	.byte	0
	.uleb128 0x5
	.4byte	.LVL25
	.4byte	0x4e9
	.uleb128 0x4
	.4byte	.LVL26
	.4byte	0x605
	.4byte	0x93c
	.uleb128 0x1
	.uleb128 0x1
	.byte	0x5a
	.uleb128 0x5
	.byte	0x3
	.4byte	.LC14
	.byte	0
	.uleb128 0x5
	.4byte	.LVL27
	.4byte	0x4f5
	.uleb128 0x4
	.4byte	.LVL28
	.4byte	0x605
	.4byte	0x95c
	.uleb128 0x1
	.uleb128 0x1
	.byte	0x5a
	.uleb128 0x5
	.byte	0x3
	.4byte	.LC13
	.byte	0
	.uleb128 0x5
	.4byte	.LVL29
	.4byte	0x501
	.uleb128 0x4
	.4byte	.LVL30
	.4byte	0x605
	.4byte	0x97c
	.uleb128 0x1
	.uleb128 0x1
	.byte	0x5a
	.uleb128 0x5
	.byte	0x3
	.4byte	.LC12
	.byte	0
	.uleb128 0x5
	.4byte	.LVL31
	.4byte	0x50d
	.uleb128 0x4
	.4byte	.LVL32
	.4byte	0x605
	.4byte	0x99c
	.uleb128 0x1
	.uleb128 0x1
	.byte	0x5a
	.uleb128 0x5
	.byte	0x3
	.4byte	.LC11
	.byte	0
	.uleb128 0x5
	.4byte	.LVL33
	.4byte	0x519
	.uleb128 0x4
	.4byte	.LVL34
	.4byte	0x605
	.4byte	0x9bc
	.uleb128 0x1
	.uleb128 0x1
	.byte	0x5a
	.uleb128 0x5
	.byte	0x3
	.4byte	.LC10
	.byte	0
	.uleb128 0x5
	.4byte	.LVL35
	.4byte	0x525
	.uleb128 0x4
	.4byte	.LVL36
	.4byte	0x605
	.4byte	0x9dc
	.uleb128 0x1
	.uleb128 0x1
	.byte	0x5a
	.uleb128 0x5
	.byte	0x3
	.4byte	.LC9
	.byte	0
	.uleb128 0x4
	.4byte	.LVL38
	.4byte	0x47e
	.4byte	0x9ef
	.uleb128 0x1
	.uleb128 0x1
	.byte	0x5d
	.uleb128 0x1
	.byte	0x33
	.byte	0
	.uleb128 0x5
	.4byte	.LVL41
	.4byte	0x4bb
	.uleb128 0x4
	.4byte	.LVL43
	.4byte	0x47e
	.4byte	0xa0b
	.uleb128 0x1
	.uleb128 0x1
	.byte	0x5d
	.uleb128 0x1
	.byte	0x31
	.byte	0
	.uleb128 0x4
	.4byte	.LVL45
	.4byte	0x605
	.4byte	0xa22
	.uleb128 0x1
	.uleb128 0x1
	.byte	0x5a
	.uleb128 0x5
	.byte	0x3
	.4byte	.LC17
	.byte	0
	.uleb128 0x4
	.4byte	.LVL48
	.4byte	0x47e
	.4byte	0xa3a
	.uleb128 0x1
	.uleb128 0x1
	.byte	0x5c
	.uleb128 0x1
	.byte	0x30
	.uleb128 0x1
	.uleb128 0x1
	.byte	0x5d
	.uleb128 0x1
	.byte	0x30
	.byte	0
	.uleb128 0x4
	.4byte	.LVL51
	.4byte	0x47e
	.4byte	0xa52
	.uleb128 0x1
	.uleb128 0x1
	.byte	0x5c
	.uleb128 0x1
	.byte	0x30
	.uleb128 0x1
	.uleb128 0x1
	.byte	0x5d
	.uleb128 0x1
	.byte	0x32
	.byte	0
	.uleb128 0x4
	.4byte	.LVL54
	.4byte	0x605
	.4byte	0xa69
	.uleb128 0x1
	.uleb128 0x1
	.byte	0x5a
	.uleb128 0x5
	.byte	0x3
	.4byte	.LC3
	.byte	0
	.uleb128 0x4
	.4byte	.LVL55
	.4byte	0x605
	.4byte	0xa80
	.uleb128 0x1
	.uleb128 0x1
	.byte	0x5a
	.uleb128 0x5
	.byte	0x3
	.4byte	.LC8
	.byte	0
	.uleb128 0x14
	.4byte	.LVL56
	.4byte	0x605
	.uleb128 0x1
	.uleb128 0x1
	.byte	0x5a
	.uleb128 0x5
	.byte	0x3
	.4byte	.LC5
	.uleb128 0x1
	.uleb128 0x1
	.byte	0x5b
	.uleb128 0x5
	.byte	0x3
	.4byte	.LC2
	.byte	0
	.byte	0
	.uleb128 0xd
	.4byte	0x309
	.4byte	0xaac
	.uleb128 0x19
	.4byte	0x32
	.byte	0
	.uleb128 0x2d
	.4byte	.LASF94
	.byte	0x2
	.byte	0x52
	.byte	0x1
	.4byte	0x68
	.byte	0x3
	.uleb128 0x2e
	.string	"__c"
	.byte	0x2
	.byte	0x52
	.byte	0xe
	.4byte	0x68
	.byte	0
	.byte	0
	.section	.debug_abbrev,"",@progbits
.Ldebug_abbrev0:
	.uleb128 0x1
	.uleb128 0x49
	.byte	0
	.uleb128 0x2
	.uleb128 0x18
	.uleb128 0x7e
	.uleb128 0x18
	.byte	0
	.byte	0
	.uleb128 0x2
	.uleb128 0xd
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
	.uleb128 0x38
	.uleb128 0xb
	.byte	0
	.byte	0
	.uleb128 0x3
	.uleb128 0x5
	.byte	0
	.uleb128 0x49
	.uleb128 0x13
	.byte	0
	.byte	0
	.uleb128 0x4
	.uleb128 0x48
	.byte	0x1
	.uleb128 0x7d
	.uleb128 0x1
	.uleb128 0x7f
	.uleb128 0x13
	.uleb128 0x1
	.uleb128 0x13
	.byte	0
	.byte	0
	.uleb128 0x5
	.uleb128 0x48
	.byte	0
	.uleb128 0x7d
	.uleb128 0x1
	.uleb128 0x7f
	.uleb128 0x13
	.byte	0
	.byte	0
	.uleb128 0x6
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
	.uleb128 0x7
	.uleb128 0xf
	.byte	0
	.uleb128 0xb
	.uleb128 0x21
	.sleb128 4
	.uleb128 0x49
	.uleb128 0x13
	.byte	0
	.byte	0
	.uleb128 0x8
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
	.uleb128 0x9
	.uleb128 0x18
	.byte	0
	.byte	0
	.byte	0
	.uleb128 0xa
	.uleb128 0x34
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
	.uleb128 0x3f
	.uleb128 0x19
	.uleb128 0x3c
	.uleb128 0x19
	.byte	0
	.byte	0
	.uleb128 0xb
	.uleb128 0x2e
	.byte	0x1
	.uleb128 0x3f
	.uleb128 0x19
	.uleb128 0x3
	.uleb128 0xe
	.uleb128 0x3a
	.uleb128 0x21
	.sleb128 14
	.uleb128 0x3b
	.uleb128 0xb
	.uleb128 0x39
	.uleb128 0x21
	.sleb128 6
	.uleb128 0x3c
	.uleb128 0x19
	.uleb128 0x1
	.uleb128 0x13
	.byte	0
	.byte	0
	.uleb128 0xc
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
	.uleb128 0x3f
	.uleb128 0x19
	.uleb128 0x3c
	.uleb128 0x19
	.byte	0
	.byte	0
	.uleb128 0xd
	.uleb128 0x1
	.byte	0x1
	.uleb128 0x49
	.uleb128 0x13
	.uleb128 0x1
	.uleb128 0x13
	.byte	0
	.byte	0
	.uleb128 0xe
	.uleb128 0x37
	.byte	0
	.uleb128 0x49
	.uleb128 0x13
	.byte	0
	.byte	0
	.uleb128 0xf
	.uleb128 0xd
	.byte	0
	.uleb128 0x3
	.uleb128 0x8
	.uleb128 0x3a
	.uleb128 0x21
	.sleb128 8
	.uleb128 0x3b
	.uleb128 0x21
	.sleb128 20
	.uleb128 0x39
	.uleb128 0x21
	.sleb128 1
	.uleb128 0x49
	.uleb128 0x13
	.uleb128 0x38
	.uleb128 0xb
	.byte	0
	.byte	0
	.uleb128 0x10
	.uleb128 0x2e
	.byte	0x1
	.uleb128 0x3f
	.uleb128 0x19
	.uleb128 0x3
	.uleb128 0xe
	.uleb128 0x3a
	.uleb128 0x21
	.sleb128 9
	.uleb128 0x3b
	.uleb128 0x5
	.uleb128 0x39
	.uleb128 0xb
	.uleb128 0x27
	.uleb128 0x19
	.uleb128 0x49
	.uleb128 0x13
	.uleb128 0x3c
	.uleb128 0x19
	.uleb128 0x1
	.uleb128 0x13
	.byte	0
	.byte	0
	.uleb128 0x11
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
	.uleb128 0x3c
	.uleb128 0x19
	.uleb128 0x1
	.uleb128 0x13
	.byte	0
	.byte	0
	.uleb128 0x12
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
	.uleb128 0x49
	.uleb128 0x13
	.uleb128 0x3c
	.uleb128 0x19
	.uleb128 0x1
	.uleb128 0x13
	.byte	0
	.byte	0
	.uleb128 0x13
	.uleb128 0x34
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
	.uleb128 0x18
	.byte	0
	.byte	0
	.uleb128 0x14
	.uleb128 0x48
	.byte	0x1
	.uleb128 0x7d
	.uleb128 0x1
	.uleb128 0x7f
	.uleb128 0x13
	.byte	0
	.byte	0
	.uleb128 0x15
	.uleb128 0x13
	.byte	0
	.uleb128 0x3
	.uleb128 0xe
	.uleb128 0x3c
	.uleb128 0x19
	.byte	0
	.byte	0
	.uleb128 0x16
	.uleb128 0x21
	.byte	0
	.uleb128 0x49
	.uleb128 0x13
	.uleb128 0x2f
	.uleb128 0xb
	.byte	0
	.byte	0
	.uleb128 0x17
	.uleb128 0x34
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
	.uleb128 0x18
	.uleb128 0xb
	.byte	0x1
	.uleb128 0x11
	.uleb128 0x1
	.uleb128 0x12
	.uleb128 0x6
	.uleb128 0x1
	.uleb128 0x13
	.byte	0
	.byte	0
	.uleb128 0x19
	.uleb128 0x21
	.byte	0
	.uleb128 0x49
	.uleb128 0x13
	.uleb128 0x2f
	.uleb128 0x21
	.sleb128 1048574
	.byte	0
	.byte	0
	.uleb128 0x1a
	.uleb128 0x34
	.byte	0
	.uleb128 0x3
	.uleb128 0x8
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
	.uleb128 0x1b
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
	.uleb128 0x1c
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
	.uleb128 0x1d
	.uleb128 0xf
	.byte	0
	.uleb128 0xb
	.uleb128 0xb
	.byte	0
	.byte	0
	.uleb128 0x1e
	.uleb128 0x26
	.byte	0
	.uleb128 0x49
	.uleb128 0x13
	.byte	0
	.byte	0
	.uleb128 0x1f
	.uleb128 0x13
	.byte	0x1
	.uleb128 0x3
	.uleb128 0xe
	.uleb128 0xb
	.uleb128 0xb
	.uleb128 0x3a
	.uleb128 0xb
	.uleb128 0x3b
	.uleb128 0xb
	.uleb128 0x39
	.uleb128 0xb
	.uleb128 0x1
	.uleb128 0x13
	.byte	0
	.byte	0
	.uleb128 0x20
	.uleb128 0xd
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
	.uleb128 0xd
	.uleb128 0xb
	.uleb128 0x6b
	.uleb128 0x5
	.byte	0
	.byte	0
	.uleb128 0x21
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
	.byte	0
	.byte	0
	.uleb128 0x22
	.uleb128 0x4
	.byte	0x1
	.uleb128 0x3e
	.uleb128 0xb
	.uleb128 0xb
	.uleb128 0xb
	.uleb128 0x49
	.uleb128 0x13
	.uleb128 0x3a
	.uleb128 0xb
	.uleb128 0x3b
	.uleb128 0xb
	.uleb128 0x39
	.uleb128 0xb
	.uleb128 0x1
	.uleb128 0x13
	.byte	0
	.byte	0
	.uleb128 0x23
	.uleb128 0x28
	.byte	0
	.uleb128 0x3
	.uleb128 0xe
	.uleb128 0x1c
	.uleb128 0xb
	.byte	0
	.byte	0
	.uleb128 0x24
	.uleb128 0x13
	.byte	0x1
	.uleb128 0xb
	.uleb128 0xb
	.uleb128 0x3a
	.uleb128 0xb
	.uleb128 0x3b
	.uleb128 0xb
	.uleb128 0x39
	.uleb128 0xb
	.uleb128 0x1
	.uleb128 0x13
	.byte	0
	.byte	0
	.uleb128 0x25
	.uleb128 0x34
	.byte	0
	.uleb128 0x47
	.uleb128 0x13
	.uleb128 0x3a
	.uleb128 0xb
	.uleb128 0x3b
	.uleb128 0xb
	.uleb128 0x39
	.uleb128 0xb
	.uleb128 0x2
	.uleb128 0x18
	.byte	0
	.byte	0
	.uleb128 0x26
	.uleb128 0x26
	.byte	0
	.byte	0
	.byte	0
	.uleb128 0x27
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
	.uleb128 0x27
	.uleb128 0x19
	.uleb128 0x49
	.uleb128 0x13
	.uleb128 0x3c
	.uleb128 0x19
	.byte	0
	.byte	0
	.uleb128 0x28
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
	.uleb128 0x49
	.uleb128 0x13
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
	.uleb128 0x29
	.uleb128 0xb
	.byte	0x1
	.uleb128 0x55
	.uleb128 0x17
	.uleb128 0x1
	.uleb128 0x13
	.byte	0
	.byte	0
	.uleb128 0x2a
	.uleb128 0xb
	.byte	0x1
	.uleb128 0x11
	.uleb128 0x1
	.uleb128 0x12
	.uleb128 0x6
	.byte	0
	.byte	0
	.uleb128 0x2b
	.uleb128 0x1d
	.byte	0x1
	.uleb128 0x31
	.uleb128 0x13
	.uleb128 0x52
	.uleb128 0x1
	.uleb128 0x2138
	.uleb128 0xb
	.uleb128 0x11
	.uleb128 0x1
	.uleb128 0x12
	.uleb128 0x6
	.uleb128 0x58
	.uleb128 0xb
	.uleb128 0x59
	.uleb128 0xb
	.uleb128 0x57
	.uleb128 0xb
	.uleb128 0x1
	.uleb128 0x13
	.byte	0
	.byte	0
	.uleb128 0x2c
	.uleb128 0x5
	.byte	0
	.uleb128 0x31
	.uleb128 0x13
	.uleb128 0x2
	.uleb128 0x17
	.uleb128 0x2137
	.uleb128 0x17
	.byte	0
	.byte	0
	.uleb128 0x2d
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
	.uleb128 0x49
	.uleb128 0x13
	.uleb128 0x20
	.uleb128 0xb
	.byte	0
	.byte	0
	.uleb128 0x2e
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
	.uleb128 0x86
	.uleb128 0x88
	.uleb128 0x90
	.uleb128 0x92
	.uleb128 0x9b
	.uleb128 0x9c
.LLST0:
	.byte	0x6
	.4byte	.LVL37
	.byte	0x4
	.uleb128 .LVL37-.LVL37
	.uleb128 .LVL38-1-.LVL37
	.uleb128 0x1
	.byte	0x5a
	.byte	0x4
	.uleb128 .LVL42-.LVL37
	.uleb128 .LVL43-1-.LVL37
	.uleb128 0x1
	.byte	0x5a
	.byte	0x4
	.uleb128 .LVL47-.LVL37
	.uleb128 .LVL48-1-.LVL37
	.uleb128 0x1
	.byte	0x5a
	.byte	0
.LVUS1:
	.uleb128 0x2e
	.uleb128 0x2f
.LLST1:
	.byte	0x8
	.4byte	.LVL15
	.uleb128 .LVL16-1-.LVL15
	.uleb128 0x2
	.byte	0x79
	.sleb128 0
	.byte	0
.LVUS2:
	.uleb128 0x87
	.uleb128 0x89
	.uleb128 0x91
	.uleb128 0x93
	.uleb128 0x98
	.uleb128 0x9f
	.uleb128 0xa3
	.uleb128 0xa7
.LLST2:
	.byte	0x6
	.4byte	.LVL37
	.byte	0x4
	.uleb128 .LVL37-.LVL37
	.uleb128 .LVL39-.LVL37
	.uleb128 0x2
	.byte	0x33
	.byte	0x9f
	.byte	0x4
	.uleb128 .LVL42-.LVL37
	.uleb128 .LVL44-.LVL37
	.uleb128 0x2
	.byte	0x31
	.byte	0x9f
	.byte	0x4
	.uleb128 .LVL46-.LVL37
	.uleb128 .LVL49-.LVL37
	.uleb128 0x2
	.byte	0x30
	.byte	0x9f
	.byte	0x4
	.uleb128 .LVL50-.LVL37
	.uleb128 .LVL52-.LVL37
	.uleb128 0x2
	.byte	0x32
	.byte	0x9f
	.byte	0
.LVUS3:
	.uleb128 0x14
	.uleb128 0x28
.LLST3:
	.byte	0x8
	.4byte	.LVL7
	.uleb128 .LVL14-.LVL7
	.uleb128 0x1
	.byte	0x59
	.byte	0
.LVUS4:
	.uleb128 0x1f
	.uleb128 0x20
.LLST4:
	.byte	0x8
	.4byte	.LVL12
	.uleb128 .LVL13-.LVL12
	.uleb128 0x2
	.byte	0x30
	.byte	0x9f
	.byte	0
.LVUS6:
	.uleb128 0x8a
	.uleb128 0x8d
.LLST6:
	.byte	0x8
	.4byte	.LVL39
	.uleb128 .LVL40-1-.LVL39
	.uleb128 0x6
	.byte	0x7c
	.sleb128 0
	.byte	0x8
	.byte	0xff
	.byte	0x1a
	.byte	0x9f
	.byte	0
.Ldebug_loc3:
	.section	.debug_aranges,"",@progbits
	.4byte	0x1c
	.2byte	0x2
	.4byte	.Ldebug_info0
	.byte	0x4
	.byte	0
	.2byte	0
	.2byte	0
	.4byte	.LFB11
	.4byte	.LFE11-.LFB11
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
	.byte	0x5
	.4byte	.LBB14
	.byte	0x4
	.uleb128 .LBB14-.LBB14
	.uleb128 .LBE14-.LBB14
	.byte	0x4
	.uleb128 .LBB15-.LBB14
	.uleb128 .LBE15-.LBB14
	.byte	0x4
	.uleb128 .LBB16-.LBB14
	.uleb128 .LBE16-.LBB14
	.byte	0x4
	.uleb128 .LBB17-.LBB14
	.uleb128 .LBE17-.LBB14
	.byte	0
.LLRL7:
	.byte	0x7
	.4byte	.LFB11
	.uleb128 .LFE11-.LFB11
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
	.uleb128 0x7
	.4byte	.LASF1
	.4byte	.LASF102
	.4byte	.LASF103
	.4byte	.LASF104
	.4byte	.LASF105
	.4byte	.LASF106
	.4byte	.LASF107
	.byte	0x2
	.uleb128 0x1
	.uleb128 0x1f
	.uleb128 0x2
	.uleb128 0xb
	.uleb128 0x11
	.4byte	.LASF0
	.byte	0
	.4byte	.LASF108
	.byte	0x1
	.4byte	.LASF109
	.byte	0x5
	.4byte	.LASF110
	.byte	0x3
	.4byte	.LASF111
	.byte	0x5
	.4byte	.LASF112
	.byte	0x4
	.4byte	.LASF113
	.byte	0x4
	.4byte	.LASF114
	.byte	0x5
	.4byte	.LASF115
	.byte	0x2
	.4byte	.LASF109
	.byte	0x6
	.4byte	.LASF116
	.byte	0x1
	.4byte	.LASF117
	.byte	0x1
	.4byte	.LASF118
	.byte	0x1
	.4byte	.LASF119
	.byte	0x2
	.4byte	.LASF120
	.byte	0x1
	.4byte	.LASF121
	.byte	0x1
	.4byte	.LASF122
	.byte	0x6
.LELTP0:
	.byte	0
	.uleb128 0x5
	.byte	0x2
	.4byte	.LM1
	.byte	0x23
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
	.byte	0x16
	.byte	0x5
	.uleb128 0x1
	.byte	0x9
	.2byte	.LM4-.LM3
	.byte	0x18
	.byte	0x5
	.uleb128 0x8
	.byte	0x9
	.2byte	.LM5-.LM4
	.byte	0
	.uleb128 0x2
	.byte	0x4
	.uleb128 0x1
	.byte	0x1
	.byte	0x5
	.uleb128 0x7
	.byte	0x9
	.2byte	.LM6-.LM5
	.byte	0
	.uleb128 0x2
	.byte	0x4
	.uleb128 0
	.byte	0x6
	.byte	0x18
	.byte	0x5
	.uleb128 0x9
	.byte	0x9
	.2byte	.LM7-.LM6
	.byte	0x1e
	.byte	0x5
	.uleb128 0x5
	.byte	0x9
	.2byte	.LM8-.LM7
	.byte	0x1
	.byte	0x5
	.uleb128 0x5
	.byte	0x9
	.2byte	.LM9-.LM8
	.byte	0
	.uleb128 0x2
	.byte	0x4
	.uleb128 0x1
	.byte	0x6
	.byte	0x1
	.byte	0x5
	.uleb128 0x5
	.byte	0x9
	.2byte	.LM10-.LM9
	.byte	0x6
	.byte	0x1
	.byte	0x5
	.uleb128 0x5
	.byte	0x9
	.2byte	.LM11-.LM10
	.byte	0
	.uleb128 0x2
	.byte	0x4
	.uleb128 0x2
	.byte	0x1
	.byte	0x5
	.uleb128 0x5
	.byte	0x9
	.2byte	.LM12-.LM11
	.byte	0
	.uleb128 0x2
	.byte	0x4
	.uleb128 0
	.byte	0x1
	.byte	0x5
	.uleb128 0x5
	.byte	0x9
	.2byte	.LM13-.LM12
	.byte	0x1
	.byte	0x5
	.uleb128 0x5
	.byte	0x9
	.2byte	.LM14-.LM13
	.byte	0x18
	.byte	0x5
	.uleb128 0x5
	.byte	0x9
	.2byte	.LM15-.LM14
	.byte	0x6
	.byte	0x1
	.byte	0x5
	.uleb128 0x8
	.byte	0x9
	.2byte	.LM16-.LM15
	.byte	0x6
	.byte	0x18
	.byte	0x5
	.uleb128 0x9
	.byte	0x9
	.2byte	.LM17-.LM16
	.byte	0x18
	.byte	0x5
	.uleb128 0x9
	.byte	0x9
	.2byte	.LM18-.LM17
	.byte	0x19
	.byte	0x5
	.uleb128 0x9
	.byte	0x9
	.2byte	.LM19-.LM18
	.byte	0x18
	.byte	0x5
	.uleb128 0x9
	.byte	0x9
	.2byte	.LM20-.LM19
	.byte	0x6
	.byte	0x1
	.byte	0x5
	.uleb128 0x1d
	.byte	0x9
	.2byte	.LM21-.LM20
	.byte	0x6
	.byte	0x18
	.byte	0x5
	.uleb128 0x9
	.byte	0x9
	.2byte	.LM22-.LM21
	.byte	0x19
	.byte	0x5
	.uleb128 0x9
	.byte	0x9
	.2byte	.LM23-.LM22
	.byte	0x18
	.byte	0x5
	.uleb128 0x9
	.byte	0x9
	.2byte	.LM24-.LM23
	.byte	0x19
	.byte	0x5
	.uleb128 0x9
	.byte	0x9
	.2byte	.LM25-.LM24
	.byte	0x1
	.byte	0x5
	.uleb128 0x9
	.byte	0x9
	.2byte	.LM26-.LM25
	.byte	0
	.uleb128 0x2
	.byte	0x4
	.uleb128 0x1
	.byte	0x1
	.byte	0x5
	.uleb128 0x9
	.byte	0x9
	.2byte	.LM27-.LM26
	.byte	0
	.uleb128 0x2
	.byte	0x4
	.uleb128 0x2
	.byte	0x1
	.byte	0x5
	.uleb128 0x9
	.byte	0x9
	.2byte	.LM28-.LM27
	.byte	0x1
	.byte	0x5
	.uleb128 0x9
	.byte	0x9
	.2byte	.LM29-.LM28
	.byte	0
	.uleb128 0x2
	.byte	0x4
	.uleb128 0
	.byte	0x1
	.byte	0x5
	.uleb128 0x9
	.byte	0x9
	.2byte	.LM30-.LM29
	.byte	0x1d
	.byte	0x5
	.uleb128 0x5
	.byte	0x9
	.2byte	.LM31-.LM30
	.byte	0x1
	.byte	0x5
	.uleb128 0xa
	.byte	0x9
	.2byte	.LM32-.LM31
	.byte	0
	.uleb128 0x2
	.byte	0x4
	.uleb128 0x1
	.byte	0x1
	.byte	0x5
	.uleb128 0x17
	.byte	0x9
	.2byte	.LM33-.LM32
	.byte	0
	.uleb128 0x2
	.byte	0x4
	.uleb128 0x3
	.byte	0x1
	.byte	0x5
	.uleb128 0x22
	.byte	0x9
	.2byte	.LM34-.LM33
	.byte	0x6
	.byte	0x1
	.byte	0x5
	.uleb128 0x28
	.byte	0x9
	.2byte	.LM35-.LM34
	.byte	0x6
	.byte	0x1
	.byte	0x5
	.uleb128 0x1e
	.byte	0x9
	.2byte	.LM36-.LM35
	.byte	0
	.uleb128 0x2
	.byte	0x4
	.uleb128 0x1
	.byte	0x1
	.byte	0x5
	.uleb128 0x17
	.byte	0x9
	.2byte	.LM37-.LM36
	.byte	0
	.uleb128 0x2
	.byte	0x4
	.uleb128 0
	.byte	0x18
	.byte	0x5
	.uleb128 0x5
	.byte	0x9
	.2byte	.LM38-.LM37
	.byte	0x6
	.byte	0x1
	.byte	0x5
	.uleb128 0x9
	.byte	0x9
	.2byte	.LM39-.LM38
	.byte	0x6
	.byte	0x18
	.byte	0x5
	.uleb128 0x5
	.byte	0x9
	.2byte	.LM40-.LM39
	.byte	0x6
	.byte	0x1
	.byte	0x5
	.uleb128 0xb
	.byte	0x9
	.2byte	.LM41-.LM40
	.byte	0x1
	.byte	0x5
	.uleb128 0xb
	.byte	0x9
	.2byte	.LM42-.LM41
	.byte	0x6
	.byte	0x19
	.byte	0x5
	.uleb128 0x5
	.byte	0x9
	.2byte	.LM43-.LM42
	.byte	0x18
	.byte	0x5
	.uleb128 0x5
	.byte	0x9
	.2byte	.LM44-.LM43
	.byte	0x18
	.byte	0x5
	.uleb128 0x5
	.byte	0x9
	.2byte	.LM45-.LM44
	.byte	0x19
	.byte	0x5
	.uleb128 0x5
	.byte	0x9
	.2byte	.LM46-.LM45
	.byte	0x19
	.byte	0x5
	.uleb128 0x9
	.byte	0x9
	.2byte	.LM47-.LM46
	.byte	0x18
	.byte	0x5
	.uleb128 0x9
	.byte	0x9
	.2byte	.LM48-.LM47
	.byte	0x18
	.byte	0x5
	.uleb128 0x9
	.byte	0x9
	.2byte	.LM49-.LM48
	.byte	0x6
	.byte	0x18
	.byte	0x5
	.uleb128 0x9
	.byte	0x9
	.2byte	.LM50-.LM49
	.byte	0x16
	.byte	0x5
	.uleb128 0xf
	.byte	0x9
	.2byte	.LM51-.LM50
	.byte	0x6
	.byte	0x18
	.byte	0x5
	.uleb128 0x9
	.byte	0x9
	.2byte	.LM52-.LM51
	.byte	0x19
	.byte	0x5
	.uleb128 0x9
	.byte	0x9
	.2byte	.LM53-.LM52
	.byte	0x20
	.byte	0x5
	.uleb128 0x1c
	.byte	0x9
	.2byte	.LM54-.LM53
	.byte	0
	.uleb128 0x2
	.byte	0x4
	.uleb128 0x1
	.byte	0x1
	.byte	0x5
	.uleb128 0x29
	.byte	0x9
	.2byte	.LM55-.LM54
	.byte	0
	.uleb128 0x2
	.byte	0x4
	.uleb128 0x2
	.byte	0x1
	.byte	0x5
	.uleb128 0x4a
	.byte	0x9
	.2byte	.LM56-.LM55
	.byte	0
	.uleb128 0x2
	.byte	0x4
	.uleb128 0
	.byte	0x1c
	.byte	0x5
	.uleb128 0x9
	.byte	0x9
	.2byte	.LM57-.LM56
	.byte	0x6
	.byte	0x1
	.byte	0x5
	.uleb128 0x13
	.byte	0x9
	.2byte	.LM58-.LM57
	.byte	0x1
	.byte	0x5
	.uleb128 0xc
	.byte	0x9
	.2byte	.LM59-.LM58
	.byte	0x6
	.byte	0x29
	.byte	0x5
	.uleb128 0xe
	.byte	0x9
	.2byte	.LM60-.LM59
	.byte	0x6
	.byte	0x1
	.byte	0x5
	.uleb128 0x11
	.byte	0x9
	.2byte	.LM61-.LM60
	.byte	0x6
	.byte	0x21
	.byte	0x5
	.uleb128 0xe
	.byte	0x9
	.2byte	.LM62-.LM61
	.byte	0x6
	.byte	0x1
	.byte	0x5
	.uleb128 0x11
	.byte	0x9
	.2byte	.LM63-.LM62
	.byte	0x6
	.byte	0x1e
	.byte	0x5
	.uleb128 0xe
	.byte	0x9
	.2byte	.LM64-.LM63
	.byte	0x6
	.byte	0x1
	.byte	0x5
	.uleb128 0x11
	.byte	0x9
	.2byte	.LM65-.LM64
	.byte	0x1f
	.byte	0x5
	.uleb128 0x9
	.byte	0x9
	.2byte	.LM66-.LM65
	.byte	0x6
	.byte	0x1
	.byte	0x5
	.uleb128 0x9
	.byte	0x9
	.2byte	.LM67-.LM66
	.byte	0x3
	.sleb128 -64
	.byte	0x1
	.byte	0x5
	.uleb128 0xb
	.byte	0x9
	.2byte	.LM68-.LM67
	.byte	0x6
	.byte	0x19
	.byte	0x5
	.uleb128 0xf
	.byte	0x9
	.2byte	.LM69-.LM68
	.byte	0x6
	.byte	0x24
	.byte	0x5
	.uleb128 0x1c
	.byte	0x9
	.2byte	.LM70-.LM69
	.byte	0
	.uleb128 0x2
	.byte	0x4
	.uleb128 0x1
	.byte	0x1
	.byte	0x5
	.uleb128 0x29
	.byte	0x9
	.2byte	.LM71-.LM70
	.byte	0
	.uleb128 0x2
	.byte	0x4
	.uleb128 0x2
	.byte	0x1
	.byte	0x5
	.uleb128 0x4a
	.byte	0x9
	.2byte	.LM72-.LM71
	.byte	0
	.uleb128 0x2
	.byte	0x4
	.uleb128 0
	.byte	0x1d
	.byte	0x5
	.uleb128 0x9
	.byte	0x9
	.2byte	.LM73-.LM72
	.byte	0x6
	.byte	0x1
	.byte	0x5
	.uleb128 0x13
	.byte	0x9
	.2byte	.LM74-.LM73
	.byte	0x1
	.byte	0x5
	.uleb128 0xc
	.byte	0x9
	.2byte	.LM75-.LM74
	.byte	0x6
	.byte	0x18
	.byte	0x5
	.uleb128 0xd
	.byte	0x9
	.2byte	.LM76-.LM75
	.byte	0x6
	.byte	0x1
	.byte	0x5
	.uleb128 0x16
	.byte	0x9
	.2byte	.LM77-.LM76
	.byte	0x1
	.byte	0x5
	.uleb128 0x10
	.byte	0x9
	.2byte	.LM78-.LM77
	.byte	0x18
	.byte	0x5
	.uleb128 0x23
	.byte	0x9
	.2byte	.LM79-.LM78
	.byte	0x16
	.byte	0x5
	.uleb128 0x10
	.byte	0x9
	.2byte	.LM80-.LM79
	.byte	0x6
	.byte	0x1a
	.byte	0x5
	.uleb128 0x14
	.byte	0x9
	.2byte	.LM81-.LM80
	.byte	0x6
	.byte	0x1
	.byte	0x5
	.uleb128 0x2b
	.byte	0x9
	.2byte	.LM82-.LM81
	.byte	0x1
	.byte	0x5
	.uleb128 0x17
	.byte	0x9
	.2byte	.LM83-.LM82
	.byte	0x6
	.byte	0x18
	.byte	0x5
	.uleb128 0x11
	.byte	0x9
	.2byte	.LM84-.LM83
	.byte	0x6
	.byte	0x1
	.byte	0x5
	.uleb128 0x2b
	.byte	0x9
	.2byte	.LM85-.LM84
	.byte	0x1a
	.byte	0x5
	.uleb128 0x1a
	.byte	0x9
	.2byte	.LM86-.LM85
	.byte	0x1
	.byte	0x5
	.uleb128 0x1f
	.byte	0x9
	.2byte	.LM87-.LM86
	.byte	0x19
	.byte	0x5
	.uleb128 0x11
	.byte	0x9
	.2byte	.LM88-.LM87
	.byte	0x15
	.byte	0x5
	.uleb128 0x13
	.byte	0x9
	.2byte	.LM89-.LM88
	.byte	0x14
	.byte	0x5
	.uleb128 0x15
	.byte	0x9
	.2byte	.LM90-.LM89
	.byte	0x6
	.byte	0x19
	.byte	0x5
	.uleb128 0x11
	.byte	0x9
	.2byte	.LM91-.LM90
	.byte	0x6
	.byte	0x1
	.byte	0x5
	.uleb128 0x1a
	.byte	0x9
	.2byte	.LM92-.LM91
	.byte	0x1a
	.byte	0x5
	.uleb128 0x11
	.byte	0x9
	.2byte	.LM93-.LM92
	.byte	0x16
	.byte	0x5
	.uleb128 0x1a
	.byte	0x9
	.2byte	.LM94-.LM93
	.byte	0x18
	.byte	0x5
	.uleb128 0x11
	.byte	0x9
	.2byte	.LM95-.LM94
	.byte	0x16
	.byte	0x5
	.uleb128 0x1a
	.byte	0x9
	.2byte	.LM96-.LM95
	.byte	0x15
	.byte	0x5
	.uleb128 0x13
	.byte	0x9
	.2byte	.LM97-.LM96
	.byte	0x6
	.byte	0x18
	.byte	0x5
	.uleb128 0x11
	.byte	0x9
	.2byte	.LM98-.LM97
	.byte	0x18
	.byte	0x5
	.uleb128 0x11
	.byte	0x9
	.2byte	.LM99-.LM98
	.byte	0x18
	.byte	0x5
	.uleb128 0x11
	.byte	0x9
	.2byte	.LM100-.LM99
	.byte	0x1
	.byte	0x5
	.uleb128 0x11
	.byte	0x9
	.2byte	.LM101-.LM100
	.byte	0x1
	.byte	0x5
	.uleb128 0x11
	.byte	0x9
	.2byte	.LM102-.LM101
	.byte	0x18
	.byte	0x5
	.uleb128 0x11
	.byte	0x9
	.2byte	.LM103-.LM102
	.byte	0x1
	.byte	0x5
	.uleb128 0x11
	.byte	0x9
	.2byte	.LM104-.LM103
	.byte	0x1
	.byte	0x5
	.uleb128 0x11
	.byte	0x9
	.2byte	.LM105-.LM104
	.byte	0x3
	.sleb128 -18
	.byte	0x1
	.byte	0x5
	.uleb128 0x1c
	.byte	0x9
	.2byte	.LM106-.LM105
	.byte	0
	.uleb128 0x2
	.byte	0x4
	.uleb128 0x1
	.byte	0x1
	.byte	0x5
	.uleb128 0x29
	.byte	0x9
	.2byte	.LM107-.LM106
	.byte	0
	.uleb128 0x2
	.byte	0x4
	.uleb128 0x2
	.byte	0x1
	.byte	0x5
	.uleb128 0x4b
	.byte	0x9
	.2byte	.LM108-.LM107
	.byte	0
	.uleb128 0x2
	.byte	0x4
	.uleb128 0
	.byte	0x6
	.byte	0x1
	.byte	0x5
	.uleb128 0x4b
	.byte	0x9
	.2byte	.LM109-.LM108
	.byte	0x6
	.byte	0x16
	.byte	0x5
	.uleb128 0x1c
	.byte	0x9
	.2byte	.LM110-.LM109
	.byte	0
	.uleb128 0x2
	.byte	0x4
	.uleb128 0x1
	.byte	0x1
	.byte	0x5
	.uleb128 0x29
	.byte	0x9
	.2byte	.LM111-.LM110
	.byte	0
	.uleb128 0x2
	.byte	0x4
	.uleb128 0x2
	.byte	0x1
	.byte	0x5
	.uleb128 0x4a
	.byte	0x9
	.2byte	.LM112-.LM111
	.byte	0
	.uleb128 0x2
	.byte	0x4
	.uleb128 0
	.byte	0x6
	.byte	0x1
	.byte	0x5
	.uleb128 0x4a
	.byte	0x9
	.2byte	.LM113-.LM112
	.byte	0x6
	.byte	0x16
	.byte	0x5
	.uleb128 0x1c
	.byte	0x9
	.2byte	.LM114-.LM113
	.byte	0
	.uleb128 0x2
	.byte	0x4
	.uleb128 0x1
	.byte	0x1
	.byte	0x5
	.uleb128 0x29
	.byte	0x9
	.2byte	.LM115-.LM114
	.byte	0
	.uleb128 0x2
	.byte	0x4
	.uleb128 0x2
	.byte	0x1
	.byte	0x5
	.uleb128 0x4b
	.byte	0x9
	.2byte	.LM116-.LM115
	.byte	0
	.uleb128 0x2
	.byte	0x4
	.uleb128 0
	.byte	0x6
	.byte	0x1
	.byte	0x5
	.uleb128 0x4b
	.byte	0x9
	.2byte	.LM117-.LM116
	.byte	0x6
	.byte	0x16
	.byte	0x5
	.uleb128 0x1c
	.byte	0x9
	.2byte	.LM118-.LM117
	.byte	0
	.uleb128 0x2
	.byte	0x4
	.uleb128 0x1
	.byte	0x1
	.byte	0x5
	.uleb128 0x29
	.byte	0x9
	.2byte	.LM119-.LM118
	.byte	0
	.uleb128 0x2
	.byte	0x4
	.uleb128 0x2
	.byte	0x1
	.byte	0x5
	.uleb128 0x4c
	.byte	0x9
	.2byte	.LM120-.LM119
	.byte	0
	.uleb128 0x2
	.byte	0x4
	.uleb128 0
	.byte	0x6
	.byte	0x1
	.byte	0x5
	.uleb128 0x4c
	.byte	0x9
	.2byte	.LM121-.LM120
	.byte	0x6
	.byte	0x16
	.byte	0x5
	.uleb128 0x1c
	.byte	0x9
	.2byte	.LM122-.LM121
	.byte	0
	.uleb128 0x2
	.byte	0x4
	.uleb128 0x1
	.byte	0x1
	.byte	0x5
	.uleb128 0x29
	.byte	0x9
	.2byte	.LM123-.LM122
	.byte	0
	.uleb128 0x2
	.byte	0x4
	.uleb128 0x2
	.byte	0x1
	.byte	0x5
	.uleb128 0x4c
	.byte	0x9
	.2byte	.LM124-.LM123
	.byte	0
	.uleb128 0x2
	.byte	0x4
	.uleb128 0
	.byte	0x6
	.byte	0x1
	.byte	0x5
	.uleb128 0x4c
	.byte	0x9
	.2byte	.LM125-.LM124
	.byte	0x6
	.byte	0x16
	.byte	0x5
	.uleb128 0x1c
	.byte	0x9
	.2byte	.LM126-.LM125
	.byte	0
	.uleb128 0x2
	.byte	0x4
	.uleb128 0x1
	.byte	0x1
	.byte	0x5
	.uleb128 0x29
	.byte	0x9
	.2byte	.LM127-.LM126
	.byte	0
	.uleb128 0x2
	.byte	0x4
	.uleb128 0x2
	.byte	0x1
	.byte	0x5
	.uleb128 0x4b
	.byte	0x9
	.2byte	.LM128-.LM127
	.byte	0
	.uleb128 0x2
	.byte	0x4
	.uleb128 0
	.byte	0x6
	.byte	0x1
	.byte	0x5
	.uleb128 0x4b
	.byte	0x9
	.2byte	.LM129-.LM128
	.byte	0x6
	.byte	0x36
	.byte	0x5
	.uleb128 0xd
	.byte	0x9
	.2byte	.LM130-.LM129
	.byte	0x6
	.byte	0x1
	.byte	0x5
	.uleb128 0x16
	.byte	0x9
	.2byte	.LM131-.LM130
	.byte	0x1
	.byte	0x5
	.uleb128 0x10
	.byte	0x9
	.2byte	.LM132-.LM131
	.byte	0x3
	.sleb128 -17
	.byte	0x1
	.byte	0x5
	.uleb128 0x23
	.byte	0x9
	.2byte	.LM133-.LM132
	.byte	0x28
	.byte	0x5
	.uleb128 0x10
	.byte	0x9
	.2byte	.LM134-.LM133
	.byte	0x6
	.byte	0x1b
	.byte	0x5
	.uleb128 0x11
	.byte	0x9
	.2byte	.LM135-.LM134
	.byte	0x18
	.byte	0x5
	.uleb128 0x11
	.byte	0x9
	.2byte	.LM136-.LM135
	.byte	0x18
	.byte	0x5
	.uleb128 0x11
	.byte	0x9
	.2byte	.LM137-.LM136
	.byte	0x6
	.byte	0x1
	.byte	0x5
	.uleb128 0x11
	.byte	0x9
	.2byte	.LM138-.LM137
	.byte	0x6
	.byte	0x12
	.byte	0x5
	.uleb128 0x11
	.byte	0x9
	.2byte	.LM139-.LM138
	.byte	0x4
	.uleb128 0x2
	.byte	0x10
	.byte	0x5
	.uleb128 0x1
	.byte	0x9
	.2byte	.LM140-.LM139
	.byte	0x19
	.byte	0x5
	.uleb128 0x3
	.byte	0x9
	.2byte	.LM141-.LM140
	.byte	0x6
	.byte	0x1
	.byte	0x5
	.uleb128 0xa
	.byte	0x9
	.2byte	.LM142-.LM141
	.byte	0x1
	.byte	0x5
	.uleb128 0xa
	.byte	0x9
	.2byte	.LM143-.LM142
	.byte	0x4
	.uleb128 0x1
	.byte	0x6
	.byte	0x1d
	.byte	0x5
	.uleb128 0x11
	.byte	0x9
	.2byte	.LM144-.LM143
	.byte	0xf
	.byte	0x5
	.uleb128 0x11
	.byte	0x9
	.2byte	.LM145-.LM144
	.byte	0x18
	.byte	0x5
	.uleb128 0x11
	.byte	0x9
	.2byte	.LM146-.LM145
	.byte	0x18
	.byte	0x5
	.uleb128 0x11
	.byte	0x9
	.2byte	.LM147-.LM146
	.byte	0x6
	.byte	0x1
	.byte	0x5
	.uleb128 0x11
	.byte	0x9
	.2byte	.LM148-.LM147
	.byte	0x6
	.byte	0x3
	.sleb128 -19
	.byte	0x1
	.byte	0x5
	.uleb128 0x16
	.byte	0x9
	.2byte	.LM149-.LM148
	.byte	0
	.uleb128 0x2
	.byte	0x4
	.uleb128 0x1
	.byte	0x1
	.byte	0x5
	.uleb128 0x41
	.byte	0x9
	.2byte	.LM150-.LM149
	.byte	0
	.uleb128 0x2
	.byte	0x4
	.uleb128 0
	.byte	0x6
	.byte	0x1
	.byte	0x5
	.uleb128 0x41
	.byte	0x9
	.2byte	.LM151-.LM150
	.byte	0x6
	.byte	0x38
	.byte	0x5
	.uleb128 0xd
	.byte	0x9
	.2byte	.LM152-.LM151
	.byte	0x18
	.byte	0x5
	.uleb128 0xd
	.byte	0x9
	.2byte	.LM153-.LM152
	.byte	0x18
	.byte	0x5
	.uleb128 0xd
	.byte	0x9
	.2byte	.LM154-.LM153
	.byte	0x6
	.byte	0x15
	.byte	0x5
	.uleb128 0x13
	.byte	0x9
	.2byte	.LM155-.LM154
	.byte	0x19
	.byte	0x5
	.uleb128 0xd
	.byte	0x9
	.2byte	.LM156-.LM155
	.byte	0x1
	.byte	0x5
	.uleb128 0xd
	.byte	0x9
	.2byte	.LM157-.LM156
	.byte	0x6
	.byte	0x19
	.byte	0x5
	.uleb128 0xd
	.byte	0x9
	.2byte	.LM158-.LM157
	.byte	0x6
	.byte	0x1
	.byte	0x5
	.uleb128 0x16
	.byte	0x9
	.2byte	.LM159-.LM158
	.byte	0x1
	.byte	0x5
	.uleb128 0x10
	.byte	0x9
	.2byte	.LM160-.LM159
	.byte	0
	.uleb128 0x2
	.byte	0x4
	.uleb128 0x1
	.byte	0x6
	.byte	0x1e
	.byte	0x5
	.uleb128 0x1c
	.byte	0x9
	.2byte	.LM161-.LM160
	.byte	0x6
	.byte	0x1
	.byte	0x5
	.uleb128 0x25
	.byte	0x9
	.2byte	.LM162-.LM161
	.byte	0
	.uleb128 0x2
	.byte	0x4
	.uleb128 0
	.byte	0x6
	.byte	0x13
	.byte	0x5
	.uleb128 0xd
	.byte	0x9
	.2byte	.LM163-.LM162
	.byte	0x18
	.byte	0x5
	.uleb128 0xd
	.byte	0x9
	.2byte	.LM164-.LM163
	.byte	0x18
	.byte	0x5
	.uleb128 0xd
	.byte	0x9
	.2byte	.LM165-.LM164
	.byte	0x19
	.byte	0x5
	.uleb128 0xd
	.byte	0x9
	.2byte	.LM166-.LM165
	.byte	0x6
	.byte	0x1
	.byte	0x5
	.uleb128 0x16
	.byte	0x9
	.2byte	.LM167-.LM166
	.byte	0x1
	.byte	0x5
	.uleb128 0x10
	.byte	0x9
	.2byte	.LM168-.LM167
	.byte	0x1a
	.byte	0x5
	.uleb128 0x9
	.byte	0x9
	.2byte	.LM169-.LM168
	.byte	0x6
	.byte	0x3
	.sleb128 -94
	.byte	0x1
	.byte	0x5
	.uleb128 0x9
	.byte	0x9
	.2byte	.LM170-.LM169
	.byte	0x18
	.byte	0x5
	.uleb128 0x9
	.byte	0x9
	.2byte	.LM171-.LM170
	.byte	0x6
	.byte	0x79
	.byte	0x5
	.uleb128 0x1
	.byte	0x9
	.2byte	.LM172-.LM171
	.byte	0x6
	.byte	0x3
	.sleb128 -81
	.byte	0x1
	.byte	0x5
	.uleb128 0x9
	.byte	0x9
	.2byte	.LM173-.LM172
	.byte	0x18
	.byte	0x5
	.uleb128 0x9
	.byte	0x9
	.2byte	.LM174-.LM173
	.byte	0x6
	.byte	0x1
	.byte	0x5
	.uleb128 0x10
	.byte	0x9
	.2byte	.LM175-.LM174
	.byte	0
	.uleb128 0x2
	.byte	0x4
	.uleb128 0x3
	.byte	0x6
	.byte	0x3
	.sleb128 -15
	.byte	0x1
	.byte	0x5
	.uleb128 0x5
	.byte	0
	.uleb128 0x5
	.byte	0x2
	.4byte	.LFE11
	.byte	0
	.uleb128 0x1
	.byte	0x1
.LELT0:
	.section	.debug_str,"MS",@progbits,1
.LASF66:
	.string	"RAM_write"
.LASF92:
	.string	"pixel"
.LASF40:
	.string	"_offset"
.LASF96:
	.string	"_IO_FILE"
.LASF59:
	.string	"pixels"
.LASF63:
	.string	"state"
.LASF30:
	.string	"_IO_save_end"
.LASF9:
	.string	"short int"
.LASF7:
	.string	"size_t"
.LASF34:
	.string	"_short_backupbuf"
.LASF74:
	.string	"oder_lbu"
.LASF94:
	.string	"putchar"
.LASF95:
	.ascii	"GNU C11 15.2.0 -U _FORTIFY_SOURCE -mcmodel=medany -mstrict-a"
	.ascii	"l"
	.string	"ign -mabi=ilp32e -misa-spec=20191213 -mtls-dialect=trad -march=rv32e_zicsr -g -O2 -O2 -std=gnu11 -fno-asynchronous-unwind-tables -fno-builtin -fno-stack-protector -fvisibility=hidden -fno-pic -fdata-sections -ffunction-sections -fzero-init-padding-bits=all"
.LASF76:
	.string	"oder_lui"
.LASF24:
	.string	"_IO_write_ptr"
.LASF19:
	.string	"_flags"
.LASF10:
	.string	"__uint32_t"
.LASF69:
	.string	"ioe_write"
.LASF83:
	.string	"memcpy"
.LASF39:
	.string	"_lock"
.LASF31:
	.string	"_markers"
.LASF21:
	.string	"_IO_read_end"
.LASF44:
	.string	"_freeres_buf"
.LASF54:
	.string	"uint8_t"
.LASF81:
	.string	"ROM_reg"
.LASF90:
	.string	"bytes_read"
.LASF49:
	.string	"_unused2"
.LASF89:
	.string	"addrr"
.LASF88:
	.string	"addrw"
.LASF77:
	.string	"oder_jalr"
.LASF12:
	.string	"long long int"
.LASF85:
	.string	"memset"
.LASF80:
	.string	"decode_instruction"
.LASF17:
	.string	"long int"
.LASF11:
	.string	"__int64_t"
.LASF87:
	.string	"printf"
.LASF36:
	.string	"_cur_column"
.LASF8:
	.string	"__uint8_t"
.LASF79:
	.string	"oder_add"
.LASF71:
	.string	"fflush"
.LASF35:
	.string	"_old_offset"
.LASF57:
	.string	"long double"
.LASF78:
	.string	"oder_addi"
.LASF3:
	.string	"unsigned char"
.LASF45:
	.string	"_prevchain"
.LASF93:
	.string	"__io_param"
.LASF70:
	.string	"putc"
.LASF6:
	.string	"signed char"
.LASF41:
	.string	"_codecvt"
.LASF14:
	.string	"long long unsigned int"
.LASF55:
	.string	"uint32_t"
.LASF2:
	.string	"unsigned int"
.LASF51:
	.string	"_IO_marker"
.LASF38:
	.string	"_shortbuf"
.LASF62:
	.string	"code"
.LASF23:
	.string	"_IO_write_base"
.LASF100:
	.string	"ioe_init"
.LASF48:
	.string	"_unused3"
.LASF20:
	.string	"_IO_read_ptr"
.LASF72:
	.string	"oder_sb"
.LASF27:
	.string	"_IO_buf_end"
.LASF99:
	.string	"AM_GPU_FBDRAW"
.LASF18:
	.string	"char"
.LASF101:
	.string	"main"
.LASF42:
	.string	"_wide_data"
.LASF43:
	.string	"_freeres_list"
.LASF67:
	.string	"addr"
.LASF82:
	.string	"fclose"
.LASF58:
	.string	"_Bool"
.LASF13:
	.string	"__uint64_t"
.LASF91:
	.string	"buffer"
.LASF4:
	.string	"short unsigned int"
.LASF60:
	.string	"sync"
.LASF5:
	.string	"long unsigned int"
.LASF25:
	.string	"_IO_write_end"
.LASF16:
	.string	"__off64_t"
.LASF46:
	.string	"_mode"
.LASF33:
	.string	"_fileno"
.LASF32:
	.string	"_chain"
.LASF53:
	.string	"_IO_wide_data"
.LASF75:
	.string	"oder_lw"
.LASF15:
	.string	"__off_t"
.LASF29:
	.string	"_IO_backup_base"
.LASF26:
	.string	"_IO_buf_base"
.LASF97:
	.string	"_flags2"
.LASF52:
	.string	"_IO_codecvt"
.LASF22:
	.string	"_IO_read_base"
.LASF61:
	.string	"AM_GPU_FBDRAW_T"
.LASF37:
	.string	"_vtable_offset"
.LASF65:
	.string	"RAM_out"
.LASF86:
	.string	"fopen"
.LASF28:
	.string	"_IO_save_base"
.LASF47:
	.string	"_total_written"
.LASF50:
	.string	"FILE"
.LASF73:
	.string	"oder_sw"
.LASF64:
	.string	"rd_l"
.LASF68:
	.string	"RAM_reg"
.LASF84:
	.string	"fread"
.LASF56:
	.string	"stdout"
.LASF98:
	.string	"_IO_lock_t"
	.section	.debug_line_str,"MS",@progbits,1
.LASF0:
	.string	"/home/yanxun_shark/projects/minirvEMU/src/main.c"
.LASF122:
	.string	"string.h"
.LASF107:
	.string	"/usr/riscv64-linux-gnu/include"
.LASF111:
	.string	"types.h"
.LASF103:
	.string	"/home/yanxun_shark/projects/ysyx-workbench/abstract-machine/am/include"
.LASF104:
	.string	"/usr/lib/gcc-cross/riscv64-linux-gnu/15/include"
.LASF112:
	.string	"struct_FILE.h"
.LASF119:
	.string	"am.h"
.LASF105:
	.string	"/usr/riscv64-linux-gnu/include/bits/types"
.LASF118:
	.string	"save.h"
.LASF115:
	.string	"amdev.h"
.LASF117:
	.string	"file_take.h"
.LASF108:
	.string	"main.c"
.LASF1:
	.string	"/home/yanxun_shark/projects/minirvEMU"
.LASF116:
	.string	"global.h"
.LASF106:
	.string	"/usr/riscv64-linux-gnu/include/bits"
.LASF114:
	.string	"stdint-uintn.h"
.LASF120:
	.string	"alu.h"
.LASF110:
	.string	"stddef.h"
.LASF102:
	.string	"/home/yanxun_shark/projects/minirvEMU/src"
.LASF109:
	.string	"stdio.h"
.LASF113:
	.string	"FILE.h"
.LASF121:
	.string	"decode.h"
	.ident	"GCC: (Ubuntu 15.2.0-16ubuntu1) 15.2.0"
	.section	.note.GNU-stack,"",@progbits
