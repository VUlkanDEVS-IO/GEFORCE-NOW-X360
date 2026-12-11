#include <stdio.h>
#include <console/console.h>
#include <input/input.h>
#include <xenos/xenos.h>

int main(void)
{
    struct controller_data_s pad = {0};

    xenos_init(VIDEO_MODE_AUTO);
    console_init();

    printf("GEFORCE-NOW-X360\n");
    printf("Xenon / libXenon build probe\n");
    printf("PowerPC ELF32 - local hardware test\n");
    printf("\n");
    printf("Press START + BACK to exit.\n");

    for (;;) {
        if (get_controller_data(&pad, 0) && pad.start && pad.back) {
            break;
        }
    }

    printf("\nProbe finished.\n");
    return 0;
}
