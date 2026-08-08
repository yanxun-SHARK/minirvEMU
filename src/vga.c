#include <stdio.h>
#include "global.h"


void draw(uint32_t color) {
    uint32_t pixel = color;

    io_write(AM_GPU_FBDRAW, x, y, &pixel, 1, 1, false);
    io_write(AM_GPU_FBDRAW, 0, 0, NULL, 0, 0, true);
}