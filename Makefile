# Define tools
CC = iverilog
SIM = vvp
VIEWER = gtkwave

# Rule for any generic testbench (*.v) -> generated .vvp
# If you have 'tb_xyz.v', Make knows this rule makes 'tb_xyz.vvp'
%: %.v
	$(CC) -o $@.vvp $<

# Generic rule to run the simulation and open the wave
# Type: make tb_full_adder_hier.wave
%.wave:
	@echo "--- Compiling and Running $* ---"
	$(CC) -o $*.vvp $*.v
	$(SIM) $*.vvp
	@echo "--- Simulation Complete. Launching GTKWave ---"
	$(VIEWER) $*.vcd &

# Special target to clean up ALL temporary files
clean:
	rm -f *.vvp *.vcd

# Tell Make these aren't real files
.PHONY: clean