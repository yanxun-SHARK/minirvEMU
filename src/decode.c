#include "decode.h"
#include "global.h"
#include <stdint.h>

uint32_t code;
uint32_t funct3;
uint32_t opcode;
int state;

void decode_instruction(uint32_t code_in, int *state_out)
{

    uint32_t inst = code_in;
    imm1 = (int32_t)inst >> 20;
    imm2 = ((inst >> 25) << 5) | ((inst >> 7) & 0x1F);
    imm2 = (int32_t)imm2;
    imm2 = (int32_t)(imm2 << 20) >> 20;
    imm3 = inst >> 12;
    
    rs1 = (inst >> 15) & 0x1F;
    rs2 = (inst >> 20) & 0x1F;
    rd_l = (inst >> 7) & 0x1F;
    funct3 = (inst >> 12) & 0x7;
    opcode = inst & 0x7F;

    switch(opcode)
    {
        case 0b0110011: *state_out = OD_add; break;
        case 0b0010011: *state_out = OD_addi; break;
        case 0b1100111: *state_out = OD_jalr; break;
        case 0b0110111: *state_out = OD_lui; break;
        case 0b0000011:
            if (funct3 == 0b010)      *state_out = OD_lw;
            else if (funct3 == 0b100) *state_out = OD_lbu;
            else                      *state_out = 0;
            break;
        case 0b0100011:
            if (funct3 == 0b010)      *state_out = OD_sw;
            else if (funct3 == 0b000) *state_out = OD_sb;
            else                      *state_out = 0;
            break;
        default: *state_out = 0; break;
    }
    state = *state_out;
}