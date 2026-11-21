library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

library neorv32;
use neorv32.neorv32_package.all;

-- Define the FPGA Board as an entity
-- assigning ports to physical pins on the board
entity neorv32_de10lite is
  generic (
    CLOCK_FREQUENCY : natural := 50_000_000; -- on-board oscillator, used directly (no PLL)
    IMEM_SIZE       : natural := 32*1024;    -- instruction memory in bytes, base 0x00000000
    DMEM_SIZE       : natural := 16*1024     -- data memory in bytes, base 0x80000000
  );
  port (
    clk_i       : in  std_ulogic;                    -- 50 MHz on-board oscillator (PIN_P11)
    gpio_o      : out std_ulogic_vector(2 downto 0); -- user LEDs LEDR0..2 (PIN_A8/A9/A10)
    uart0_txd_o : out std_ulogic;                    -- UART0 TX (assign to GPIO-header pins when using the bootloader path)
    uart0_rxd_i : in  std_ulogic                     -- UART0 RX (assign to GPIO-header pins when using the bootloader path)
  ); 	
end neorv32_de10lite;

architecture rtl of neorv32_de10lite is

  -- Power-on reset: hold reset for 2**15 clock cycles (0.66 ms at 50 MHz) after configuration.
  signal por_cnt : unsigned(15 downto 0) := (others => '0');
  signal rstn    : std_ulogic := '0';

  signal gpio_out : std_ulogic_vector(31 downto 0);

begin


  reset_generator: process(clk_i)
  begin
    if rising_edge(clk_i) then
      if por_cnt(por_cnt'left) = '0' then
        por_cnt <= por_cnt + 1;
      end if;
      rstn <= por_cnt(por_cnt'left);
    end if;
  end process;

  -- The SoC --------------------------------------------------------------------------------
  neorv32_top_inst: neorv32_top
  generic map (
    -- Clocking --
    CLOCK_FREQUENCY  => CLOCK_FREQUENCY,
    -- Boot: start directly from the hardwired IMEM image (neorv32_imem_image.vhd, no bootloader) --
    BOOT_MODE_SELECT => 2,
    -- ISA: rv32imac_zicsr_zicntr_zifencei (A = Zaamo + Zalrsc) --
    RISCV_ISA_C      => true,
    RISCV_ISA_M      => true,
    RISCV_ISA_Zaamo  => true,
    RISCV_ISA_Zalrsc => true,
    RISCV_ISA_Zicntr => true,
    -- Memories --
    IMEM_EN          => true,
    IMEM_SIZE        => IMEM_SIZE,
    DMEM_EN          => true,
    DMEM_SIZE        => DMEM_SIZE,
    -- Peripherals --
    IO_GPIO_NUM      => 3,
    IO_CLINT_EN      => true,
    IO_UART0_EN      => true
  )
  port map (
    clk_i       => clk_i,
    rstn_i      => rstn,
    gpio_o      => gpio_out,
    uart0_txd_o => uart0_txd_o,
    uart0_rxd_i => uart0_rxd_i
  );

  gpio_o <= gpio_out(2 downto 0);

end architecture;