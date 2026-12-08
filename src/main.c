#include <stdio.h>
#include <stdint.h>
#include "alu.h"
#include "file_take.h"
#include "decode.h"
#include "global.h"
#include "save.h"
#include <assert.h>

FILE *pf = NULL;

int main()
{
    if(ioe_init()) {
        printf("初始化成功\n");
    }
    else {
        printf("初始化失败\n");
        return -1;
    }
    
    const char *image_path = "bin/vga_custom.bin";
    pf = fopen(image_path, "rb");
    if (!pf) {
        image_path = "bin/vga.bin";
        pf = fopen(image_path, "rb");
    }
    if (pf) {
        printf("文件打开成功，文件名：%s\n", image_path);
        memset(ram, 0, sizeof(ram));
        memset(rom, 0, sizeof(rom));
        
        uint8_t buffer[0xFFFFF];
        size_t bytes_read = fread(buffer, 1, sizeof(buffer), pf);
        printf("正在加载数据: %d 字节\n", (int)bytes_read);
        
        memcpy(ram, buffer, bytes_read);
        memcpy(rom, buffer, bytes_read);
        
        file_close();
    } else {
        perror(image_path);
        return -1;
    }
    
    for (int i = 0; i < 32; i++) rd[i] = 0;
    pc4 = 0x00000000;
    state = 0;
    
    uint32_t addrw;
    uint32_t addrr;
    int sel;

    while (1)
    {   
        addrr = pc4;
        ROM_reg(addrr, &code);
        state = 0;
        decode_instruction(code, &state);
        
        switch(state)
        {
            case OD_add:   oder_add();  /*printf("add\ncode:%#08x\n", code);*/break;
            case OD_addi:  oder_addi(); /*printf("addi\ncode:%#08x\n", code);*/break;
            case OD_jalr:  oder_jalr(); /*printf("jalr\ncode:%#08x\n", code);*/break;
            case OD_lui:   oder_lui();  /*printf("lui\ncode:%#08x\n", code);*/break;
            case OD_lw:    oder_lw();   /*printf("lw\ncode:%#08x\n", code);*/break;
            case OD_lbu:   oder_lbu();  /*printf("lbu\ncode:%#08x\n", code);*/break;
            case OD_sw:    oder_sw();   /*printf("sw\ncode:%#08x\n", code);*/break;
            case OD_sb:    oder_sb();   /*printf("sb\ncode:%#08x\n", code);*/break;
            default: printf("未知指令 code:%#08x\n", code); break;
        }
        
        
        if (state == OD_sw) {
            if (addr == 0x10000000) {
                putchar(RAM_write & 0xFF);
                fflush(stdout);
            } else if (addr >= 0x20000000 && addr <= 0x20040000) {
                idx = (addr - 0x20000000) / 4;
            
                x = (idx &0xFF);
                y = ((idx>>8) &0xFF);
                uint32_t pixel = RAM_write;
                io_write(AM_GPU_FBDRAW, x, y, &pixel, 1, 1, false);
                io_write(AM_GPU_FBDRAW, 0, 0, NULL, 0, 0, true);
            } else {
                addrw = addr;
                sel = ss;
                RAM_reg(addrw, &RAM_out, RAM_write, sel);
            }
        }
        else if (state == OD_sb) {
            if (addr == 0x10000000) {
                putchar(RAM_write & 0xFF);
                fflush(stdout);
            } else {
                addrw = addr;
                sel = sb;
                RAM_reg(addrw, &RAM_out, RAM_write, sel);
            }
        }
        else if (state == OD_lw) {
            addrw = addr & ~0x3;
            sel = ll;
            RAM_reg(addrw, &RAM_out, 0, sel);
            
            if (rd_l != 0) rd[rd_l] = RAM_out;
        }
        else if (state == OD_lbu) {
            addrw = addr;
            sel = lb;
            RAM_reg(addrw, &RAM_out, 0, sel);
            
            if (rd_l != 0) rd[rd_l] = RAM_out;
        }

//        printf("pc: %#08x, rd[%d]=%#x\n", pc4, rd_l, rd[rd_l]);
    }
    
    file_close();
    return 0;
}
