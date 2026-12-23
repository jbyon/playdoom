HEAP_SIZE      = 8388208
STACK_SIZE     = 61800

PRODUCT = PlayDoom.pdx

# Locate the SDK
SDK = ${PLAYDATE_SDK_PATH}
ifeq ($(SDK),)
	SDK = $(shell egrep '^\s*SDKRoot' ~/.Playdate/config | head -n 1 | cut -c9-)
endif

ifeq ($(SDK),)
$(error SDK path not found; set ENV value PLAYDATE_SDK_PATH)
endif

######
# IMPORTANT: You must add your source folders to VPATH for make to find them
# ex: VPATH += src1:src2
######

VPATH += src

# List C source files here
SRC = $(wildcard src/*.c)

# List all user directories here
UINCDIR = 

# List user asm files
UASRC = 

# List all user C define here, like -D_DEBUG=1
UDEFS = 
# Doom Strolling: `make SHOW_FPS=1` draws the frame-rate counter in the top-left corner.
ifeq ($(SHOW_FPS),1)
UDEFS += -DSHOW_FPS
endif

# Define ASM defines here
UADEFS = 

# List the user directory to look for the libraries here
ULIBDIR =

# List all user libraries here
ULIBS =

include $(SDK)/C_API/buildsupport/common.mk

# TODO clean up code that triggers the strict prototypes warning
# -Oz needs GCC 12 or newer; fall back to -Os on older toolchains.
SIZE_OPT := $(shell arm-none-eabi-gcc -Oz -E -x c /dev/null >/dev/null 2>&1 && echo -Oz || echo -Os)
CPFLAGS += -Wno-strict-prototypes -DNDEBUG $(SIZE_OPT) -flto
LDFLAGS += -flto
