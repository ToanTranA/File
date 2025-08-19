# Makefile for alu_project using QuesaSim / ModelSim style

# === Variables ===
SRC_DIR = src
TB_DIR = tb
ENV_DIR = env
LIB_DIR = work

SRCS := $(wildcard $(SRC_DIR)/*.v)
TB := $(wildcard $(TB_DIR)/*.v)
ENVS := $(wildcard $(ENV_DIR)/*.v)
ALL_V := $(SRCS) $(TB) $(ENVS)

TOP = alu_tb

# === Targets ===
.PHONY: all run gui clean

# Compile all Verilog sources
all: $(LIB_DIR)/.lib_created
	@echo "Compiling Verilog files with vlog..."
	@vlog -work $(LIB_DIR) $(ALL_V)

# Create library if not exists
$(LIB_DIR)/.lib_created:
	@echo "Creating library work..."
	@vlib $(LIB_DIR)
	@vmap work $(LIB_DIR)
	@touch $(LIB_DIR)/.lib_created

# Run simulation in console mode
run: all
	@echo "Running simulation in console mode..."
	@vsim -c -lib work $(TOP) -do "run 2000ns; quit"

# Run simulation in GUI mode
gui: all
	@echo "Running simulation in GUI mode..."
	@vsim -lib work $(TOP)

# Clean generated files
clean:
	@echo "Cleaning up..."
	@rm -rf transcript vsim.wlf work
