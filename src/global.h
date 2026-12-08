#ifndef GLOBAL_H
#define GLOBAL_H
#include <stdint.h>
#include <am.h>
#include <klib-macros.h>
#define ll 0
#define ss 1
#define lb 2
#define sb 3



extern uint32_t code;
extern uint32_t funct3;
extern uint32_t opcode;
extern int state;

extern uint32_t rd[32];
extern uint32_t rs1;
extern uint32_t rs2;
extern uint32_t rs1_out;
extern uint32_t rs2_out;
extern uint32_t rd_l;
extern uint32_t imm1;
extern uint32_t imm2;
extern uint32_t imm3;
extern uint32_t RAM_out;
extern uint32_t RAM_write;
extern uint32_t addr;
extern uint32_t pc4;
extern uint32_t reg;
extern uint32_t idx;

extern int x;
extern int y;

extern unsigned char ram[0xFFFFF];
extern unsigned char rom[0xFFFFF];

#endif

