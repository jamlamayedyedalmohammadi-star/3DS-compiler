#include <3ds.h>
#include <string.h>
// Compile with devkitARM + libctru
#define BTN_D (kHeld & KEY_DRIGHT)
#define BTN_A (kHeld & KEY_DLEFT)
#define BTN_W (kHeld & KEY_DUP)
#define BTN_S (kHeld & KEY_DDOWN)
#define BTN_SPACE (kHeld & KEY_A)
int main(int argc, char **argv) {
  gfxInitDefault();
  float px = 180, py = 100, pz = 0;
  while (aptMainLoop()) {
    hidScanInput();
    u32 kHeld = hidKeysHeld();
    if (kHeld & KEY_START) break;
    if (BTN_D) {
    px += 8;
    }
    if (BTN_A) {
    px -= 8;
    }
    if (BTN_W) {
    pz -= 8;
    }
    if (BTN_S) {
    pz += 8;
    }
    if (BTN_SPACE) {
    py -= 8;
    }
    u8* fb = gfxGetFramebuffer(GFX_TOP, GFX_LEFT, NULL, NULL);
    memset(fb, 0, 240 * 400 * 3);
    gfxFlushBuffers();
    gfxSwapBuffers();
    gspWaitForVBlank();
  }
  gfxExit();
  return 0;
}
