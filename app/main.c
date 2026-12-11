#include <stdbool.h>
#include <stdint.h>

#include "xsdk/gpu.h"
#include "xsdk/kernel.h"
#include "xsdk/log.h"
#include "xsdk/present.h"
#include "xsdk/text.h"

enum {
    DISPLAY_BUFFERS = 2,
    SWAP_INTERVAL = 1,
    BEGIN_TIMEOUT_MS = 5000,
    CLEAR_ARGB = 0xFF06110A
};

static bool wants_exit(void)
{
    INPUT_STATE input = { 0 };
    if (XamInputGetState(0, 0, &input) != ERROR_SUCCESS)
        return false;

    return (input.gamepad.buttons & (INPUT_GAMEPAD_A | INPUT_GAMEPAD_BACK)) != 0;
}

static void draw_screen(uint32_t width, uint32_t height)
{
    uint32_t address = 0;
    const NTSTATUS begin = xsdk_present_begin(&address, BEGIN_TIMEOUT_MS);
    if (!NT_SUCCESS(begin)) {
        xsdk_log_write("gfn360: present begin failed: 0x%08X", (unsigned)begin);
        return;
    }

    xsdk_gpu_set_target(width, height);
    xsdk_text_draw(72, 74, 3, 0xFFB7FF8A, "GEFORCE NOW X360");
    xsdk_text_draw(72, 178, 2, 0xFFB7FF8A, "XBOX 360 RGH / JTAG");
    xsdk_text_draw(72, 270, 2, 0xFFB7FF8A, "NATIVE APPLICATION PREVIEW");
    xsdk_text_draw(72, 380, 2, 0xFFB7FF8A, "STREAMING: NOT IMPLEMENTED");
    xsdk_text_draw(72, 438, 2, 0xFFB7FF8A, "NVIDIA SERVICE: NOT CONNECTED");
    xsdk_text_draw(72, 590, 2, 0xFFB7FF8A, "PRESS A OR BACK TO EXIT");
    xsdk_gpu_resolve(address, width, height, CLEAR_ARGB);
    xsdk_present_end();
}

int main(void)
{
    xsdk_log_write("gfn360: preview title started");
    xsdk_log_write("gfn360: this build is a native XEX packaging and input/display test only");

    NTSTATUS status = xsdk_gpu_open();
    if (!NT_SUCCESS(status)) {
        xsdk_log_write("gfn360: GPU open failed: 0x%08X", (unsigned)status);
        return 1;
    }

    status = xsdk_text_open();
    if (!NT_SUCCESS(status)) {
        xsdk_log_write("gfn360: text open failed: 0x%08X", (unsigned)status);
        xsdk_gpu_close();
        return 1;
    }

    uint32_t width = 0;
    uint32_t height = 0;
    status = xsdk_present_open(XSDK_DISPLAY_720P, DISPLAY_BUFFERS, SWAP_INTERVAL, &width, &height);
    if (!NT_SUCCESS(status)) {
        xsdk_log_write("gfn360: display open failed: 0x%08X", (unsigned)status);
        xsdk_text_close();
        xsdk_gpu_close();
        return 1;
    }

    xsdk_log_write("gfn360: display %ux%u", (unsigned)width, (unsigned)height);

    while (!wants_exit())
        draw_screen(width, height);

    xsdk_present_close();
    xsdk_text_close();
    status = xsdk_gpu_close();
    xsdk_log_write("gfn360: exit status 0x%08X", (unsigned)status);
    return 0;
}
