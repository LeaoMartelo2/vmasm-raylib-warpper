# Raylib VMASM example

Small example on how to use the [VMASM](https://github.com/LeaoMartelo2/virtual_machine) `dlopen` and `extern` to use [Raylib](https://github.com/raysan5/raylib) from the VMASM interpreter.

Simply run the VMASM assembler on `test.asm`, and make sure the `libwrapper.so` is in the right place, and is correctly linking (finding the path) to raylib's `.so`

This is not making nowhere near all of the bindings for all of the functions, but just a small example to showcase the ability to link with C libraries (even though theres currently a limitation of only
being able to pass up to 4 arguments, and all of the types being the vmasm WORD size)

