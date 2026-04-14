#ifndef SAVE_H
#define SAVE_H

#include <stdio.h>
#include <stdint.h>
#include "file_take.h"
#include "dbg.h"
#include "global.h"

#define ll 0
#define ss 1

void RAM_reg(uint32_t addrw, uint32_t *read_rd, uint32_t write_rd, int sel);



void ROM_reg(uint32_t addrr, uint32_t *read_rd);









#endif