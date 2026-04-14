#include <stdio.h>
#include <stdint.h>
#include "alu.h"
#include "file_take.h"
#include "decode.h"
#include "global.h"
#include "save.h"

int main()
{
    file_open("minirvEMU/bin/mem.bin", "wb+");

    uint32_t addrw;
    uint32_t addrr;
    int sel;
    while (1)
    {
        //地址计算
        reg = (state == OD_jair)?addr & 0xfffffffe:pc4;
        addrr = reg;
        addrw = addr;
        sel = addr & 0x2f;
    
        //取值
        //void RAM_reg(uint32_t addrw(地址), uint32_t *read_rd（读取指针）, uint32_t write_rd(写入指针), int sel(模式选择))
        //void ROM_reg(uint32_t addrr, uint32_t *read_rd)
        RAM_reg(addrw,RAM_out,RAM_write,sel);
        ROM_reg(addrr,code);

        int state = 0;

        decode_instruction(code, &state);

        switch(state)
        {
            case OD_add:   printf("this command: add\n"); break;
            case OD_addi:  printf("this command: addi\n"); break;
            case OD_jair:  printf("this command: jair\n"); break;
            case OD_lui:   printf("this command: lui\n"); break;
            case OD_lw:    printf("this command: lw\n"); break;
            case OD_lbu:   printf("this command: lbu\n"); break;
            case OD_sw:    printf("this command: sw\n"); break;
            case OD_sb:    printf("this command: sb\n"); break;
            default: break;
        }

        switch(state)
        {
            case OD_add:   oder_add(); break;
            case OD_addi:  oder_addi(); break;
            case OD_jair:  oder_jair(); break;
            case OD_lui:   oder_lui(); break;
            case OD_lw:    oder_lw(); break;
            case OD_lbu:   oder_lbu(); break;
            case OD_sw:    oder_sw(); break;
            case OD_sb:    oder_sb(); break;
            default: break;
        }
        printf("当前数据情况\nrd:0x%x,%u\nrs1:0x%x,%u\nrs2:0x%x,%u\naddr:0x%x,%u\n",rd[rd_l],rd[rd_l],rd[rs1],rd[rs1],rd[rs2],rd[rs2],addr,addr);
        

    }    
    file_close();
    return 0;
}