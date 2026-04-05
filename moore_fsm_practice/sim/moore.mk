SIM    = iverilog
VIEWER = gtkwave
RTL    = moore_fsm.v
TB     = tb_moore_fsm.v
OUT    = sim_moore
VCD    = moore_fsm.vcd

all: clean sim

compile:
	$(SIM) -o $(OUT) $(RTL) $(TB)

sim: compile
	vvp $(OUT)

view:
	$(VIEWER) $(VCD) &

clean:
	rm -f $(OUT) $(VCD)
