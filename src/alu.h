#ifndef ALU_H
#define ALU_H

#include<stdio.h>
#include"dbg.h"
#include <stdint.h>

//函数声明 
void oder_add();//加
void oder_addi();//立即数加
void oder_jair();//指令跳转
void oder_lui();//立即数载入，低12位补充0
void oder_lw();//加载字32位
void oder_lbu();//加载字节8位
void oder_sw();//储存字32位
void oder_sb();//储存字节8位

/*void oder_add(rs1_out,rs2_out,rd_data);//加
void oder_addi(rs1_out,imm,rd_data);//立即数加
void oder_jair();//指令跳转
void oder_lui(imm,rd_data);//立即数载入，低12位补充0
void oder_lw(addr,RAM_out,rd_data);//加载字32位
void oder_lbu(addr,RAM_out,rd_data);//加载字节8位
void oder_sw(rs2_out);//储存字32位
void oder_sb(rs2_out);//储存字节8位*/

// 全局变量外部声明
extern uint32_t rd[16];
extern uint32_t rs1;
extern uint32_t rs2;
extern uint32_t rs1_out;
extern uint32_t rs2_out;
extern uint32_t rd_l;
extern uint32_t imm1;
extern uint32_t imm2;
extern uint32_t imm3;
extern uint32_t RAM_out;
extern uint32_t RAM_write;
extern uint32_t addr;
extern uint32_t pc4;
extern uint32_t reg;

#endif