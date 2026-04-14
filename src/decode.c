#include "decode.h"
#include "global.h"
#include <stdint.h>


uint32_t code;
uint32_t funct3;
uint32_t opcode;
int state;

void decode_instruction(uint32_t code_in, int *state_out)
{
    code = code_in;

    
    imm1 = (int32_t)(code << 20) >> 20;
    imm2 = (int32_t)((((code >> 25) & 0x7F) << 5) | ((code >> 7) & 0x1F)) << 20 >> 20;
    imm3 = (code >> 12) & 0xFFFFF;

    rs1 = (code >> 15) & 0x1F;
    rs2 = (code >> 20) & 0x1F;
    rd_l = (code >> 7) & 0x1F;
    funct3 = (code >> 12) & 0x7;
    opcode = code & 0x7F;

    switch(opcode)
    {
        case 0b0110011: *state_out = OD_add; break;
        case 0b0010011: *state_out = OD_addi; break;
        case 0b1100111: *state_out = OD_jair; break;
        case 0b0110111: *state_out = OD_lui; break;
        case 0b0000011:
            *state_out = (funct3 == 0b010) ? OD_lw : OD_lbu;
            break;
        case 0b0100011:
            *state_out = (funct3 == 0b010) ? OD_sw : OD_sb;
            break;
        default: *state_out = 0; break;
    }
    state = *state_out;
}