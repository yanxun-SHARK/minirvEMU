#include "alu.h"
#include "global.h"
#include "save.h"
#include <stdint.h>

int x;
int y;
uint32_t rd[32];
uint32_t rs1 = 0;
uint32_t rs2 = 0;
uint32_t rs1_out = 0;
uint32_t rs2_out = 0;
uint32_t rd_l = 0;
uint32_t imm1 = 0;
uint32_t imm2 = 0;
uint32_t imm3 = 0;
uint32_t RAM_out = 0;
uint32_t RAM_write = 0;
uint32_t addr = 0;
uint32_t pc4 = 0;
uint32_t reg = 0;
uint32_t idx;

void oder_add()
{
    if (rd_l != 0) rd[rd_l] = rd[rs1] + rd[rs2];
    addr = 0;
    RAM_write = 0;
    pc4 = pc4 + 4;
}

void oder_addi()
{
    if (rd_l != 0) rd[rd_l] = rd[rs1] + imm1;
    addr = 0;
    RAM_write = 0;
    pc4 = pc4 + 4;
}

void oder_jalr()
{
    uint32_t target = (rd[rs1] + imm1) & 0xfffffffe;
    if (rd_l != 0) rd[rd_l] = pc4 + 4;
    addr = target;
    RAM_write = 0;
    pc4 = target;
}

void oder_lui()
{
    if (rd_l != 0) rd[rd_l] = imm3 << 12;
    RAM_write = 0;
    pc4 = pc4 + 4;
}


void oder_lw()
{
    addr = imm1 + rd[rs1];
    RAM_write = 0;
    pc4 = pc4 + 4;
}

void oder_lbu()
{
    addr = imm1 + rd[rs1];
    RAM_write = 0;
    pc4 = pc4 + 4;
}

void oder_sw()
{
    addr = imm2 + rd[rs1];
    RAM_write = rd[rs2];
    pc4 = pc4 + 4;
}

void oder_sb()
{
    addr = imm2 + rd[rs1];
    RAM_write = rd[rs2] & 0xFF;
    pc4 = pc4 + 4;
}