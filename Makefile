NAME := spx

SRC_DIR := src
OBJ_DIR := obj
INC_DIR := include

CC ?= cc
CFLAGS ?= -Wall -Wextra -Werror -std=c11 -O3 -DNDEBUG
CPPFLAGS += -I$(INC_DIR) -I$(SRC_DIR) -Ithird_party/stb
LDFLAGS ?=
LDLIBS ?= -lm

USE_OPENMP ?= 0

SRCS := \
	$(SRC_DIR)/main.c \
	$(SRC_DIR)/spx_args.c \
	$(SRC_DIR)/spx_backend.c \
	$(SRC_DIR)/spx_cli.c \
	$(SRC_DIR)/spx_chunk.c \
	$(SRC_DIR)/spx_image.c \
	$(SRC_DIR)/spx_image_stb.c \
	$(SRC_DIR)/spx_parse_utils.c \
	$(SRC_DIR)/spx_paths.c \
	$(SRC_DIR)/spx_preview.c \
	$(SRC_DIR)/spx_process.c \
	$(SRC_DIR)/spx_rotation.c \
	$(SRC_DIR)/spx_runtime.c \
	$(SRC_DIR)/spx_video.c \
	$(SRC_DIR)/spx_workers.c

OBJS := $(SRCS:$(SRC_DIR)/%.c=$(OBJ_DIR)/%.o)

ifeq ($(USE_OPENMP),1)
CFLAGS += -fopenmp -DSPX_HAS_OPENMP=1
LDFLAGS += -fopenmp
endif

MKDIR_P := mkdir -p
RM := rm -f
RMDIR := rm -rf

.PHONY: all clean fclean re help

all: $(NAME)

$(NAME): $(OBJS)
	$(CC) $(OBJS) $(LDFLAGS) $(LDLIBS) -o $@

$(OBJ_DIR)/%.o: $(SRC_DIR)/%.c
	@$(MKDIR_P) $(dir $@)
	$(CC) $(CPPFLAGS) $(CFLAGS) -c $< -o $@

clean:
	$(RMDIR) $(OBJ_DIR)

fclean: clean
	$(RM) $(NAME) $(NAME).exe

re: fclean all

help:
	@printf "make            Build single-thread by default.\n"
	@printf "make USE_OPENMP=1  Build with OpenMP when toolchain supports it.\n"
	@printf "make clean      Remove object files.\n"
	@printf "make fclean     Remove objects and binary.\n"
	@printf "make re         Rebuild from scratch.\n"
