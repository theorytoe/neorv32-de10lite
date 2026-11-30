# DE10-Standard Bring-Up

## Hardware
- Board: Terasic DE10-Standard
- FPGA: Cyclone V 5CSXFC6D6F31C6
- Tools: Quartus Prime Lite 25.1
- Existing project and top-level name: neorv32_de10lite

## Pin Assignments
- clk_i: PIN_AF14
- gpio_o[0] / LEDR0: PIN_AA24
- gpio_o[1] / LEDR1: PIN_AB23
- gpio_o[2] / LEDR2: PIN_AC23
- I/O standard: 3.3-V LVTTL

## Verified Functionality
NEORV32 writes and reads back eight QOGPU registers through XBUS.
The register bank begins at 0x90000000 and contains:
scratch, V0_X, V0_Y, V1_X, V1_Y, V2_X, V2_Y, and color.

These are temporary test registers. Coordinates use signed 16.16.
Color uses 0x00RRGGBB.

## LED Results
- Only LEDR0 on: all register comparisons passed.
- Only LEDR1 on: mismatch or processor exception.
- Only LEDR2 on: test started but has not completed.

Hardware result: only LEDR0 illuminated.

## Rebuild
1. Initialize the pinned NEORV32 submodule:
   git submodule update --init --recursive
2. Restore the embedded test program from the repository root:
   Copy-Item tests\de10_standard\neorv32_imem_image.vhd neorv32\rtl\core\neorv32_imem_image.vhd -Force
3. Open neorv32_de10lite.qpf in Quartus.
4. Run a full compilation.
5. Program output_files\neorv32_de10lite.sof using onboard USB-Blaster.
   Select the FPGA in the detected JTAG chain; leave SOCVHPS unprogrammed.

The embedded test is RISC-V machine code, not the Ada application.
Loading the SOF configures the FPGA temporarily; reload after power loss.

## Remaining Work
Rasterization, depth testing, framebuffer integration, Ada driver integration,
and VGA display output are not implemented by this register test.
