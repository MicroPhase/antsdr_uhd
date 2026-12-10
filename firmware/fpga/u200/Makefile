.PHONY: all project bitstream export rebuild clean

all: bitstream

project:
	./scripts/recreate_vivado_project.sh

bitstream:
	./scripts/build_bitstream.sh

export:
	./scripts/export_artifacts.sh

rebuild: project
	./scripts/build_bitstream.sh

clean:
	rm -rf vivado artifacts .Xil
	rm -f vivado*.log vivado*.jou
