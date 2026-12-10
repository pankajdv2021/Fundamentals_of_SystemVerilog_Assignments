# Default settings (override from command line)
DIR  ?= Assignment_1
TOP  ?= tb
SRCS ?= $(wildcard $(DIR)/*.sv)
WAVE ?= $(DIR)/waves.fst
OBJ  ?= $(DIR)/obj_dir

VFLAGS = --binary --timing -j 0 -Wno-fatal --trace-fst -Mdir $(OBJ)

.PHONY: all build run wave clean clean_all help

all: run

build:
	verilator $(VFLAGS) $(SRCS) --top-module $(TOP)

run: build
	cd $(DIR) && ./obj_dir/V$(TOP)

wave: run
	gtkwave $(WAVE) &

clean:
	rm -rf $(OBJ) $(DIR)/*.fst $(DIR)/*.vcd

clean_all:
	find . -type d -name "obj_dir" -exec rm -rf {} +
	find . -type f \( -name "*.fst" -o -name "*.vcd" \) -delete

help:
	@echo "========================================================"
	@echo " Supported Verilator SV Makefile Commands"
	@echo "========================================================"
	@echo "  make DIR=01_test              : Compile & run folder"
	@echo "  make wave DIR=01_test         : Run & open GTKWave"
	@echo "  make DIR=01_test TOP=my_tb    : Custom top module"
	@echo "  make clean DIR=01_test        : Clean one folder"
	@echo "  make clean_all                : Clean all folders"
	@echo "========================================================"