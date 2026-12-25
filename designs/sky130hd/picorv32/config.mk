export PLATFORM = sky130hd
export DESIGN_NAME = picorv32
export DESIGN_NICKNAME = picorv32

export VERILOG_FILES = $(sort $(wildcard $(DESIGN_HOME)/src/picorv32/*.v))
export SDC_FILE = $(DESIGN_HOME)/sky130hd/picorv32/constraint.sdc

export SYNTH_HDL_FRONTEND = slang
export LEC_CHECK = 0

export CORE_UTILIZATION ?= 45
export CORE_ASPECT_RATIO ?= 1
export CORE_MARGIN ?= 2
export PLACE_DENSITY_LB_ADDON ?= 0.10

export TNS_END_PERCENT = 100
export SETUP_REPAIR_PHASES = PARALLEL_EVAL
export REBUFFER_SIZE_DRIVER = 1
