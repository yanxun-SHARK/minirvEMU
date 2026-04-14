#include "dbg.h"
#include "alu.h"
#include <stdint.h>
#include "global.h"

uint32_t rd[16];
uint32_t rs1 = 0x0;
uint32_t rs2 = 0x0;
uint32_t rs1_out = 0x0;//可惜根本没用到
uint32_t rs2_out = 0x0;//也是
uint32_t rd_l = 0x0;
uint32_t imm1 = 0x0;
uint32_t imm2 = 0x0;
uint32_t imm3 = 0x0;
uint32_t RAM_out = 0x0;
uint32_t RAM_write = 0x0;
uint32_t addr = 0x0;
uint32_t pc4 = 0x0;
uint32_t reg = 0x0;

void oder_add()
{
    rd[rd_l] = rd[rs1] + rd[rs2];
    addr = rd[rs1] + rd[rs2];
    pc4 = reg + 4;
}

void oder_addi()
{
    rd[rd_l] = rd[rs1] + imm1;
    addr = imm1 + rd[rs1];
    pc4 = reg + 4;
}

void oder_jair()
{
    addr = imm1 + rd[rs1];
}

void oder_lui()
{
    rd[rd_l] = imm3 << 12;
    pc4 = reg + 4;
}

void oder_lw()
{
    rd[rd_l] = RAM_out;
    addr = imm1 + rd[rs1];
    pc4 = reg + 4;
}

void oder_lbu()
{
    addr = imm1 + rd[rs1];
    uint32_t byte_offset = addr & 0x3;

    switch(byte_offset)
    {
        case 0: rd[rd_l] = RAM_out & 0xFF; break;
        case 1: rd[rd_l] = (RAM_out >> 8) & 0xFF; break;
        case 2: rd[rd_l] = (RAM_out >> 16) & 0xFF; break;
        case 3: rd[rd_l] = (RAM_out >> 24) & 0xFF; break;
        default: break;
    }
    pc4 = reg + 4;
}

void oder_sw()
{
    RAM_write = rd[rs2];
    addr = imm2 + rd[rs1];
    pc4 = reg + 4;
}

void oder_sb()
{
    addr = imm2 + rd[rs1];
    uint32_t byte_offset = addr & 0x3;
    uint32_t b = rd[rs2] & 0xFF;

    switch(byte_offset)
    {
        case 0: RAM_write = b; break;
        case 1: RAM_write = b << 8; break;
        case 2: RAM_write = b << 16; break;
        case 3: RAM_write = b << 24; break;
        default: break;
    }
    pc4 = reg + 4;
}