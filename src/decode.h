#ifndef DECODE_H
#define DECODE_H

#include <stdio.h>
#include "dbg.h"
#include <stdint.h>
#include "global.h"

#define OD_add   0x01
#define OD_addi  0x02
#define OD_jair  0x03
#define OD_lui   0x04
#define OD_lw    0x05
#define OD_lbu   0x06
#define OD_sw    0x07
#define OD_sb    0x08

void decode_instruction(uint32_t code, int *state);

#endif