# 1. Clean up (try to delete work, ignore error if it doesn't exist)
if {[file exists work]} {
    vdel -lib work -all
}

# 2. Create library
vlib work

# 3. Compile (Order matters!)
vlog -sv src/alu_pkg.sv
vlog -sv src/alu_if.sv
vlog -sv src/alu.sv
vlog -sv tb/alu_tb.sv

# 4. Load Simulation
# -voptargs=+acc is needed to see waves in optimized mode
vsim -voptargs=+acc work.alu_tb

# 5. Add waves (Optional - customize signals here)
add wave -position insertpoint sim:/alu_tb/alu_bus/*

# 6. Run
run -all