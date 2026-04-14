#include"save.h"



void RAM_reg(uint32_t addrw, uint32_t *read_rd, uint32_t write_rd, int sel)
{
    if (!read_rd) return;
    switch(sel)
    {
        case ll:
            file_read(addrw, read_rd);
            break;
        case ss:
            file_write(addrw, write_rd);
            break;
        default:
            *read_rd = 0;
            break;
    }
}

void ROM_reg(uint32_t addrr, uint32_t *read_rd)
{
    if (read_rd)
        file_read(addrr, read_rd);
}