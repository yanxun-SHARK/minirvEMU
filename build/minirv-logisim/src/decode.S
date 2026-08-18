#include "/home/yanxun_shark/projects/ysyx-workbench/abstract-machine/tools/minirv/inst-replace.h"
	.file	"decode.c"
	.option nopic
	.attribute arch, "rv32e2p0_zicsr2p0"
	.attribute unaligned_access, 0
	.attribute stack_align, 4
	.text
.Ltext0:
	.section	.text.decode_instruction,"ax",@progbits
	.align	2
	.globl	decode_instruction
	.hidden	decode_instruction
	.type	decode_instruction, @function
decode_instruction:
.LVL0:
.LFB0:
.LM1:
	.cfi_startproc
.LM2:
.LM3:
.LM4:
	srli	a3,a0,7
.LM5:
	srli	a5,a0,25
.LM6:
	andi	a3,a3,31
.LM7:
	slli	a5,a5,5
.LM8:
	addi	sp,sp,-8
	.cfi_def_cfa_offset 8
.LM9:
	or	a5,a5,a3
.LM10:
	srli	t0,a0,12
.LM11:
	srli	t1,a0,15
.LM12:
	srli	a2,a0,20
.LM13:
	sw	s0,4(sp)
	sw	s1,0(sp)
	.cfi_offset 8, -4
	.cfi_offset 9, -8
.LM14:
	slli	s0,a5,20
.LM15:
	andi	a4,a0,127
.LM16:
	li	t2,51
.LM17:
	srai	a5,s0,20
.LM18:
	andi	t1,t1,31
.LM19:
	andi	s0,t0,7
.LM20:
	andi	s1,a2,31
.LM21:
	srai	a0,a0,20
.LVL1:
.LM22:
.LM23:
.LM24:
.LM25:
.LM26:
.LM27:
.LM28:
.LM29:
.LM30:
.LM31:
	beq	a4,t2,.L6
	bgtu	a4,t2,.L3
	li	t2,19
	li	a2,2
	beq	a4,t2,.L2
	li	t2,35
	beq	a4,t2,.L4
	li	t2,3
	bne	a4,t2,.L14
.LM32:
.LM33:
	mv	t2,a2
	li	a2,5
	beq	s0,t2,.L2
.LM34:
.LM35:
	li	t2,4
	li	a2,6
	beq	s0,t2,.L2
.L14:
	li	a2,0
.L2:
.LM36:
	la t2, imm1; sw a0, 0(t2);
.LM37:
	la a0, imm2; sw a5, 0(a0);
.LM38:
	la a5, rs2; sw s1, 0(a5);
.LM39:
	la a5, funct3; sw s0, 0(a5);
.LM40:
	la a5, imm3; sw t0, 0(a5);
.LM41:
	lw	s0,4(sp)
	.cfi_remember_state
	.cfi_restore 8
.LM42:
	la a5, rs1; sw t1, 0(a5);
.LM43:
	la a5, rd_l; sw a3, 0(a5);
.LM44:
	la a5, opcode; sw a4, 0(a5);
.LM45:
	sw	a2,0(a1)
.LM46:
.LM47:
	la a5, state; sw a2, 0(a5);
.LM48:
	lw	s1,0(sp)
	.cfi_restore 9
	addi	sp,sp,8
	.cfi_def_cfa_offset 0
	jr	ra
.L3:
	.cfi_restore_state
.LM49:
	li	t2,55
	li	a2,4
	beq	a4,t2,.L2
	li	t2,103
	li	a2,0
	bne	a4,t2,.L2
	li	a2,3
	j	.L2
.L4:
.LM50:
.LM51:
	mv	t2,a2
	li	a2,7
	beq	s0,t2,.L2
.LM52:
.LM53:
	seqz	a2,s0
	slli	a2,a2,3
	j	.L2
.L6:
.LM54:
	li	a2,1
	j	.L2
	.cfi_endproc
.LFE0:
	.size	decode_instruction, .-decode_instruction
	.hidden	state
	.globl	state
	.section	.sbss.state,"aw",@nobits
	.align	2
	.type	state, @object
	.size	state, 4
state:
	.zero	4
	.hidden	opcode
	.globl	opcode
	.section	.sbss.opcode,"aw",@nobits
	.align	2
	.type	opcode, @object
	.size	opcode, 4
opcode:
	.zero	4
	.hidden	funct3
	.globl	funct3
	.section	.sbss.funct3,"aw",@nobits
	.align	2
	.type	funct3, @object
	.size	funct3, 4
funct3:
	.zero	4
	.hidden	code
	.globl	code
	.section	.sbss.code,"aw",@nobits
	.align	2
	.type	code, @object
	.size	code, 4
code:
	.zero	4
	.text
.Letext0:
	.section	.debug_info,"",@progbits
.Ldebug_info0:
	.4byte	0x1a1
	.2byte	0x5
	.byte	0x1
	.byte	0x4
	.4byte	.Ldebug_abbrev0
	.uleb128 0x6
	.4byte	.LASF27
	.byte	0x1d
	.4byte	.LASF0
	.4byte	.LASF1
	.4byte	.LLRL2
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
	.uleb128 0x3
	.4byte	.LASF9
	.byte	0x2
	.byte	0x29
	.byte	0x14
	.4byte	0x63
	.uleb128 0x7
	.byte	0x4
	.byte	0x5
	.string	"int"
	.uleb128 0x3
	.4byte	.LASF10
	.byte	0x2
	.byte	0x2a
	.byte	0x16
	.4byte	0x2d
	.uleb128 0x1
	.byte	0x8
	.byte	0x5
	.4byte	.LASF11
	.uleb128 0x1
	.byte	0x4
	.byte	0x5
	.4byte	.LASF12
	.uleb128 0x1
	.byte	0x1
	.byte	0x8
	.4byte	.LASF13
	.uleb128 0x3
	.4byte	.LASF14
	.byte	0x3
	.byte	0x1a
	.byte	0x13
	.4byte	0x57
	.uleb128 0x3
	.4byte	.LASF15
	.byte	0x4
	.byte	0x1a
	.byte	0x14
	.4byte	0x6a
	.uleb128 0x1
	.byte	0x10
	.byte	0x4
	.4byte	.LASF16
	.uleb128 0x1
	.byte	0x1
	.byte	0x2
	.4byte	.LASF17
	.uleb128 0x2
	.4byte	.LASF18
	.byte	0xd
	.byte	0x11
	.4byte	0x97
	.uleb128 0x2
	.4byte	.LASF19
	.byte	0xe
	.byte	0x11
	.4byte	0x97
	.uleb128 0x2
	.4byte	.LASF20
	.byte	0xf
	.byte	0x11
	.4byte	0x97
	.uleb128 0x2
	.4byte	.LASF21
	.byte	0x10
	.byte	0xc
	.4byte	0x63
	.uleb128 0x5
	.string	"rs1"
	.byte	0x13
	.4byte	0x97
	.uleb128 0x5
	.string	"rs2"
	.byte	0x14
	.4byte	0x97
	.uleb128 0x2
	.4byte	.LASF22
	.byte	0x17
	.byte	0x11
	.4byte	0x97
	.uleb128 0x2
	.4byte	.LASF23
	.byte	0x18
	.byte	0x11
	.4byte	0x97
	.uleb128 0x2
	.4byte	.LASF24
	.byte	0x19
	.byte	0x11
	.4byte	0x97
	.uleb128 0x2
	.4byte	.LASF25
	.byte	0x1a
	.byte	0x11
	.4byte	0x97
	.uleb128 0x4
	.4byte	0xb1
	.byte	0x5
	.byte	0xa
	.uleb128 0x5
	.byte	0x3
	.4byte	code
	.uleb128 0x4
	.4byte	0xbc
	.byte	0x6
	.byte	0xa
	.uleb128 0x5
	.byte	0x3
	.4byte	funct3
	.uleb128 0x4
	.4byte	0xc7
	.byte	0x7
	.byte	0xa
	.uleb128 0x5
	.byte	0x3
	.4byte	opcode
	.uleb128 0x4
	.4byte	0xd2
	.byte	0x8
	.byte	0x5
	.uleb128 0x5
	.byte	0x3
	.4byte	state
	.uleb128 0x8
	.4byte	.LASF28
	.byte	0x1
	.byte	0xa
	.byte	0x6
	.4byte	.LFB0
	.4byte	.LFE0-.LFB0
	.uleb128 0x1
	.byte	0x9c
	.4byte	0x19e
	.uleb128 0x9
	.4byte	.LASF29
	.byte	0x1
	.byte	0xa
	.byte	0x22
	.4byte	0x97
	.4byte	.LLST0
	.4byte	.LVUS0
	.uleb128 0xa
	.4byte	.LASF30
	.byte	0x1
	.byte	0xa
	.byte	0x30
	.4byte	0x19e
	.uleb128 0x1
	.byte	0x5b
	.uleb128 0xb
	.4byte	.LASF26
	.byte	0x1
	.byte	0xd
	.byte	0xe
	.4byte	0x97
	.4byte	.LLST1
	.4byte	.LVUS1
	.byte	0
	.uleb128 0xc
	.byte	0x4
	.4byte	0x63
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
	.uleb128 0x34
	.byte	0
	.uleb128 0x3
	.uleb128 0xe
	.uleb128 0x3a
	.uleb128 0x21
	.sleb128 5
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
	.uleb128 0x5
	.uleb128 0x34
	.byte	0
	.uleb128 0x3
	.uleb128 0x8
	.uleb128 0x3a
	.uleb128 0x21
	.sleb128 5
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
	.uleb128 0x9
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
	.uleb128 0x17
	.uleb128 0x2137
	.uleb128 0x17
	.byte	0
	.byte	0
	.uleb128 0xa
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
	.uleb128 0xb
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
	.uleb128 0xc
	.uleb128 0xf
	.byte	0
	.uleb128 0xb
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
	.uleb128 0
	.uleb128 0x15
	.uleb128 0x15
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
	.uleb128 .LFE0-.LVL0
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
	.byte	0
.LVUS1:
	.uleb128 0x2
	.uleb128 0x15
	.uleb128 0x15
	.uleb128 0
.LLST1:
	.byte	0x6
	.4byte	.LVL0
	.byte	0x4
	.uleb128 .LVL0-.LVL0
	.uleb128 .LVL1-.LVL0
	.uleb128 0x1
	.byte	0x5a
	.byte	0x4
	.uleb128 .LVL1-.LVL0
	.uleb128 .LFE0-.LVL0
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
	.4byte	.LFB0
	.4byte	.LFE0-.LFB0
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
.LLRL2:
	.byte	0x7
	.4byte	.LFB0
	.uleb128 .LFE0-.LFB0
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
	.4byte	.LASF31
	.4byte	.LASF32
	.byte	0x2
	.uleb128 0x1
	.uleb128 0x1f
	.uleb128 0x2
	.uleb128 0xb
	.uleb128 0x6
	.4byte	.LASF0
	.byte	0
	.4byte	.LASF33
	.byte	0x1
	.4byte	.LASF34
	.byte	0x2
	.4byte	.LASF35
	.byte	0x2
	.4byte	.LASF36
	.byte	0x2
	.4byte	.LASF37
	.byte	0x1
.LELTP0:
	.byte	0
	.uleb128 0x5
	.byte	0x2
	.4byte	.LM1
	.byte	0x21
	.byte	0x5
	.uleb128 0x1
	.byte	0x9
	.2byte	.LM2-.LM1
	.byte	0x19
	.byte	0x5
	.uleb128 0x5
	.byte	0x9
	.2byte	.LM3-.LM2
	.byte	0x18
	.byte	0x5
	.uleb128 0x5
	.byte	0x9
	.2byte	.LM4-.LM3
	.byte	0x6
	.byte	0x18
	.byte	0x5
	.uleb128 0x29
	.byte	0x9
	.2byte	.LM5-.LM4
	.byte	0x1
	.byte	0x5
	.uleb128 0x13
	.byte	0x9
	.2byte	.LM6-.LM5
	.byte	0x1
	.byte	0x5
	.uleb128 0x2f
	.byte	0x9
	.2byte	.LM7-.LM6
	.byte	0x1
	.byte	0x5
	.uleb128 0x1a
	.byte	0x9
	.2byte	.LM8-.LM7
	.byte	0x13
	.byte	0x5
	.uleb128 0x1
	.byte	0x9
	.2byte	.LM9-.LM8
	.byte	0x1b
	.byte	0x5
	.uleb128 0x20
	.byte	0x9
	.2byte	.LM10-.LM9
	.byte	0x1a
	.byte	0x5
	.uleb128 0x11
	.byte	0x9
	.2byte	.LM11-.LM10
	.byte	0x19
	.byte	0x5
	.uleb128 0x11
	.byte	0x9
	.2byte	.LM12-.LM11
	.byte	0x18
	.byte	0x5
	.uleb128 0x11
	.byte	0x9
	.2byte	.LM13-.LM12
	.byte	0xd
	.byte	0x5
	.uleb128 0x1
	.byte	0x9
	.2byte	.LM14-.LM13
	.byte	0x1d
	.byte	0x5
	.uleb128 0x22
	.byte	0x9
	.2byte	.LM15-.LM14
	.byte	0x1e
	.byte	0x5
	.uleb128 0x13
	.byte	0x9
	.2byte	.LM16-.LM15
	.byte	0x19
	.byte	0x5
	.uleb128 0x5
	.byte	0x9
	.2byte	.LM17-.LM16
	.byte	0xe
	.byte	0x5
	.uleb128 0x22
	.byte	0x9
	.2byte	.LM18-.LM17
	.byte	0x1a
	.byte	0x5
	.uleb128 0x18
	.byte	0x9
	.2byte	.LM19-.LM18
	.byte	0x1a
	.byte	0x5
	.uleb128 0x1b
	.byte	0x9
	.2byte	.LM20-.LM19
	.byte	0x15
	.byte	0x5
	.uleb128 0x18
	.byte	0x9
	.2byte	.LM21-.LM20
	.byte	0x10
	.byte	0x5
	.uleb128 0x1a
	.byte	0x9
	.2byte	.LM22-.LM21
	.byte	0x6
	.byte	0x18
	.byte	0x5
	.uleb128 0x5
	.byte	0x9
	.2byte	.LM23-.LM22
	.byte	0x18
	.byte	0x5
	.uleb128 0x5
	.byte	0x9
	.2byte	.LM24-.LM23
	.byte	0x18
	.byte	0x5
	.uleb128 0x5
	.byte	0x9
	.2byte	.LM25-.LM24
	.byte	0x18
	.byte	0x5
	.uleb128 0x5
	.byte	0x9
	.2byte	.LM26-.LM25
	.byte	0x19
	.byte	0x5
	.uleb128 0x5
	.byte	0x9
	.2byte	.LM27-.LM26
	.byte	0x18
	.byte	0x5
	.uleb128 0x5
	.byte	0x9
	.2byte	.LM28-.LM27
	.byte	0x18
	.byte	0x5
	.uleb128 0x5
	.byte	0x9
	.2byte	.LM29-.LM28
	.byte	0x18
	.byte	0x5
	.uleb128 0x5
	.byte	0x9
	.2byte	.LM30-.LM29
	.byte	0x18
	.byte	0x5
	.uleb128 0x5
	.byte	0x9
	.2byte	.LM31-.LM30
	.byte	0x19
	.byte	0x5
	.uleb128 0x5
	.byte	0x9
	.2byte	.LM32-.LM31
	.byte	0x1e
	.byte	0x5
	.uleb128 0xd
	.byte	0x9
	.2byte	.LM33-.LM32
	.byte	0x6
	.byte	0x1
	.byte	0x5
	.uleb128 0x10
	.byte	0x9
	.2byte	.LM34-.LM33
	.byte	0x6
	.byte	0x18
	.byte	0x5
	.uleb128 0x12
	.byte	0x9
	.2byte	.LM35-.LM34
	.byte	0x6
	.byte	0x1
	.byte	0x5
	.uleb128 0x15
	.byte	0x9
	.2byte	.LM36-.LM35
	.byte	0x3
	.sleb128 -20
	.byte	0x1
	.byte	0x5
	.uleb128 0xa
	.byte	0x9
	.2byte	.LM37-.LM36
	.byte	0x1a
	.byte	0x5
	.uleb128 0xa
	.byte	0x9
	.2byte	.LM38-.LM37
	.byte	0x1b
	.byte	0x5
	.uleb128 0x9
	.byte	0x9
	.2byte	.LM39-.LM38
	.byte	0x19
	.byte	0x5
	.uleb128 0xc
	.byte	0x9
	.2byte	.LM40-.LM39
	.byte	0x12
	.byte	0x5
	.uleb128 0xa
	.byte	0x9
	.2byte	.LM41-.LM40
	.byte	0x32
	.byte	0x5
	.uleb128 0x1
	.byte	0x9
	.2byte	.LM42-.LM41
	.byte	0x3
	.sleb128 -25
	.byte	0x1
	.byte	0x5
	.uleb128 0x9
	.byte	0x9
	.2byte	.LM43-.LM42
	.byte	0x19
	.byte	0x5
	.uleb128 0xa
	.byte	0x9
	.2byte	.LM44-.LM43
	.byte	0x19
	.byte	0x5
	.uleb128 0xc
	.byte	0x9
	.2byte	.LM45-.LM44
	.byte	0x1b
	.byte	0x5
	.uleb128 0x24
	.byte	0x9
	.2byte	.LM46-.LM45
	.byte	0x6
	.byte	0x27
	.byte	0x5
	.uleb128 0x5
	.byte	0x9
	.2byte	.LM47-.LM46
	.byte	0x6
	.byte	0x1
	.byte	0x5
	.uleb128 0xb
	.byte	0x9
	.2byte	.LM48-.LM47
	.byte	0x18
	.byte	0x5
	.uleb128 0x1
	.byte	0x9
	.2byte	.LM49-.LM48
	.byte	0x3
	.sleb128 -19
	.byte	0x1
	.byte	0x5
	.uleb128 0x5
	.byte	0x9
	.2byte	.LM50-.LM49
	.byte	0x6
	.byte	0x23
	.byte	0x5
	.uleb128 0xd
	.byte	0x9
	.2byte	.LM51-.LM50
	.byte	0x6
	.byte	0x1
	.byte	0x5
	.uleb128 0x10
	.byte	0x9
	.2byte	.LM52-.LM51
	.byte	0x6
	.byte	0x18
	.byte	0x5
	.uleb128 0x12
	.byte	0x9
	.2byte	.LM53-.LM52
	.byte	0x6
	.byte	0x1
	.byte	0x5
	.uleb128 0x15
	.byte	0x9
	.2byte	.LM54-.LM53
	.byte	0x3
	.sleb128 -13
	.byte	0x1
	.byte	0x5
	.uleb128 0x5
	.byte	0
	.uleb128 0x5
	.byte	0x2
	.4byte	.LFE0
	.byte	0
	.uleb128 0x1
	.byte	0x1
.LELT0:
	.section	.debug_str,"MS",@progbits,1
.LASF29:
	.string	"code_in"
.LASF21:
	.string	"state"
.LASF9:
	.string	"__int32_t"
.LASF22:
	.string	"rd_l"
.LASF19:
	.string	"funct3"
.LASF4:
	.string	"unsigned char"
.LASF6:
	.string	"long unsigned int"
.LASF5:
	.string	"short unsigned int"
.LASF23:
	.string	"imm1"
.LASF24:
	.string	"imm2"
.LASF25:
	.string	"imm3"
.LASF26:
	.string	"inst"
.LASF10:
	.string	"__uint32_t"
.LASF18:
	.string	"code"
.LASF20:
	.string	"opcode"
.LASF3:
	.string	"unsigned int"
.LASF2:
	.string	"long long unsigned int"
.LASF30:
	.string	"state_out"
.LASF14:
	.string	"int32_t"
.LASF11:
	.string	"long long int"
.LASF28:
	.string	"decode_instruction"
.LASF8:
	.string	"short int"
.LASF15:
	.string	"uint32_t"
.LASF12:
	.string	"long int"
.LASF13:
	.string	"char"
.LASF16:
	.string	"long double"
.LASF7:
	.string	"signed char"
.LASF27:
	.ascii	"GNU C11 15.2.0 -U _FORTIFY_SOURCE -mcmodel=medany -mstrict-a"
	.ascii	"l"
	.string	"ign -mabi=ilp32e -misa-spec=20191213 -mtls-dialect=trad -march=rv32e_zicsr -g -O2 -O2 -std=gnu11 -fno-asynchronous-unwind-tables -fno-builtin -fno-stack-protector -fvisibility=hidden -fno-pic -fdata-sections -ffunction-sections -fzero-init-padding-bits=all"
.LASF17:
	.string	"_Bool"
	.section	.debug_line_str,"MS",@progbits,1
.LASF0:
	.string	"/home/yanxun_shark/projects/minirvEMU/src/decode.c"
.LASF31:
	.string	"/home/yanxun_shark/projects/minirvEMU/src"
.LASF35:
	.string	"stdint-intn.h"
.LASF33:
	.string	"decode.c"
.LASF37:
	.string	"global.h"
.LASF34:
	.string	"types.h"
.LASF36:
	.string	"stdint-uintn.h"
.LASF1:
	.string	"/home/yanxun_shark/projects/minirvEMU"
.LASF32:
	.string	"/usr/riscv64-linux-gnu/include/bits"
	.ident	"GCC: (Ubuntu 15.2.0-16ubuntu1) 15.2.0"
	.section	.note.GNU-stack,"",@progbits
