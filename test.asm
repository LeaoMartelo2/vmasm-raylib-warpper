toggle_verbose 0

strlen @lib_path, $10
dlopen @lib_path, $10

mov 800, $arg_a
mov 600, $arg_b

strlen @rl_InitWindow, $10
extern @rl_InitWindow, $10

mov 0, $0



begin_loop:

strlen @rl_WindowShouldClose, $10
extern @rl_WindowShouldClose, $10



cmp $ret, $0
je .drawloop
jmp .end


drawloop:

    strlen @rl_BeginDrawing, $10
    extern @rl_BeginDrawing, $10

    mov 0, $arg_a
    mov 127, $arg_b
    mov 127, $arg_c
    strlen @rl_ClearBackground, $10
    extern @rl_ClearBackground, $10

   
    strlen @rl_EndDrawing, $10
    extern @rl_EndDrawing, $10

jmp .begin_loop

    
    

end:
    strlen @rl_CloseWindow, $10
    extern @rl_CloseWindow, $10
halt


.data
    lib_path: "./raylib/libwrapper.so"
    exposed_function: "exposed_function"
    rl_InitWindow: "rl_InitWindow"
    rl_WindowShouldClose: "rl_WindowShouldClose"
    rl_BeginDrawing: "rl_BeginDrawing"
    rl_EndDrawing: "rl_EndDrawing"
    rl_ClearBackground: "rl_ClearBackground"
    rl_CloseWindow: "rl_CloseWindow"
