// substitute this for your own path to raylib's header
#include "raylib-5.5_linux_amd64/include/raylib.h"
#include <stdint.h>
#include <stdio.h>

typedef int32_t i32;

i32 rl_InitWindow(i32 width, i32 heigth){ 
    InitWindow(width, heigth, "Hello from VMASM");
    return 0;
}

i32 rl_ClearBackground(i32 r, i32 g, i32 b) {
    Color color = {r, g, b, 0};
    ClearBackground(color);
    return 0;
}

i32 rl_WindowShouldClose() {
    return WindowShouldClose() ? 1: 0;
}

i32 rl_BeginDrawing() {
    BeginDrawing();
    return 0;
}

i32 rl_EndDrawing() {
    EndDrawing();
    return 0;
}

i32 rl_CloseWindow() {
    CloseWindow();
    return 0;
}


i32 exposed_function(i32 a, i32 b, i32 c, i32 d) {
    printf("a = %d\n", a);
    printf("b = %d\n", b);
    printf("c = %d\n", c);
    printf("d = %d\n", d);
    return 0;
}

