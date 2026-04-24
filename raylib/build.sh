gcc -fPIC -shared -o libwrapper.so wrapper.c -L./raylib-5.5_linux_amd64/lib/ -lraylib -lm 

# substitute for your own path to raylib's .so file
