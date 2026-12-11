cmake_minimum_required(VERSION 3.25)
project(gfn360 C)

add_executable(gfn360 main.c)
set_target_properties(gfn360 PROPERTIES C_STANDARD 17 C_EXTENSIONS ON)
target_compile_options(gfn360 PRIVATE -Wall -Wextra -Werror)

xsdk_add_xex(gfn360
    TITLE_ID 0x47464E58
    NAME "GEFORCE NOW X360"
    VERSION 0.1.0.0
)
