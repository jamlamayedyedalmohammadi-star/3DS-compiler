include $(DEVKITARM)/3ds_rules

TARGET := html_viewer
BUILD := build
SOURCES := source
ARCH := -march=armv6k -mtune=mpcore -mfloat-abi=hard -mtp=soft
CFLAGS := -g -Wall -O2 -mword-relocations -fomit-frame-pointer -ffunction-sections $(ARCH) -D__3DS__
LDFLAGS := -specs=3dsx.specs -g $(ARCH)
LIBS := -lcitro3d -lctru -lm
INCFLAGS := -I$(BUILD) -I$(CTRULIB)/include
LIBPATHS := -L$(CTRULIB)/lib

OBJS := $(BUILD)/main.o $(BUILD)/vshader.shbin.o

all: $(TARGET).3dsx

$(TARGET).3dsx: $(TARGET).elf
	3dsxtool $< $@

$(TARGET).elf: $(OBJS)
	$(CC) $(LDFLAGS) $(OBJS) $(LIBPATHS) $(LIBS) -o $@

$(BUILD)/main.o: $(SOURCES)/main.c $(BUILD)/vshader.shbin.o | $(BUILD)
	$(CC) $(CFLAGS) $(INCFLAGS) -c $< -o $@

$(BUILD)/vshader.shbin.o: $(SOURCES)/vshader.v.pica | $(BUILD)
	picasso -o $(BUILD)/vshader.shbin $<
	bin2s $(BUILD)/vshader.shbin | $(AS) -o $@
	echo "extern const u8 vshader_shbin[]; extern const u32 vshader_shbin_size;" > $(BUILD)/vshader_shbin.h

$(BUILD):
	mkdir -p $@
