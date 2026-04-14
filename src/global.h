#ifndef GLOBAL_H
#define GLOBAL_H
#include <stdint.h>

extern uint32_t rd[16];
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
extern uint32_t code;
extern uint32_t funct3;
extern uint32_t opcode;
extern int state;

#endif