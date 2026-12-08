#include "save.h"

unsigned char ram[0xFFFFF];
unsigned char rom[0xFFFFF];

void RAM_reg(uint32_t addrw, uint32_t *read_rd, uint32_t write_rd, int sel)
{
    if (!read_rd) return;
    switch(sel)
    {
        case ll:
            if (addrw + 3 <= 0xFFFFE) {
                *read_rd = (ram[addrw] << 0) |
                          (ram[addrw + 1] << 8) |
                          (ram[addrw + 2] << 16) |
                          (ram[addrw + 3] << 24);
            } else {
                *read_rd = 0;
            }
            break;
        case ss:
            if (addrw + 3 <= 0xFFFFE) {
                ram[addrw] = write_rd & 0xFF;
                ram[addrw + 1] = (write_rd >> 8) & 0xFF;
                ram[addrw + 2] = (write_rd >> 16) & 0xFF;
                ram[addrw + 3] = (write_rd >> 24) & 0xFF;
            }
            break;
        case lb:
            if (addrw <= 0xFFFFE) {
                *read_rd = ram[addrw];
            } else {
                *read_rd = 0;
            }
            break;
        case sb:
            if (addrw <= 0xFFFFE) {
                ram[addrw] = write_rd & 0xFF;
            }
            break;
        default:
            *read_rd = 0;
            break;
    }
}

void ROM_reg(uint32_t addrr, uint32_t *read_rd)
{
    if (!read_rd) return;
    
    if (addrr + 3 < 0xFFFFF) {
        *read_rd = (rom[addrr] << 0) |
                   (rom[addrr + 1] << 8) |
                   (rom[addrr + 2] << 16) |
                   (rom[addrr + 3] << 24);  
    } else {
        *read_rd = 0;
    }
}