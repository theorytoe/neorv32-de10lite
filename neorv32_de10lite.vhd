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
    clk_i  : in  std_ulogic; -- DE10-Standard clock: PIN_AF14
    gpio_o : out std_ulogic_vector(2 downto 0)
  );
end neorv32_de10lite;

architecture rtl of neorv32_de10lite is

  -- Power-on reset: hold reset for 2**15 clock cycles (0.66 ms at 50 MHz) after configuration.
  signal por_cnt : unsigned(15 downto 0) := (others => '0');
  signal rstn    : std_ulogic := '0';

  signal xb_addr, xb_wdata, xb_rdata : std_ulogic_vector(31 downto 0);
  signal xb_sel : std_ulogic_vector(3 downto 0);
  signal xb_we, xb_stb, xb_cyc, xb_ack, xb_err : std_ulogic;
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
    XBUS_EN          => true,
    IO_GPIO_NUM      => 3,
    IO_CLINT_EN      => true,
    IO_UART0_EN      => true
  )
   port map (
    clk_i       => clk_i,
    rstn_i      => rstn,
    gpio_o      => gpio_out,
    uart0_txd_o => open,
    uart0_rxd_i => '1',
    xbus_adr_o => xb_addr, xbus_dat_o => xb_wdata,
    xbus_sel_o => xb_sel, xbus_we_o => xb_we,
    xbus_stb_o => xb_stb, xbus_cyc_o => xb_cyc,
    xbus_dat_i => xb_rdata, xbus_ack_i => xb_ack,
    xbus_err_i => xb_err, xbus_cti_o => open, xbus_tag_o => open
  );

  -- All external bus requests go to this demo peripheral. No caches/bursts.
  regs: entity work.qogpu_xbus_regs
    port map (clk => clk_i, rst_n => rstn,
      cyc_i => xb_cyc, stb_i => xb_stb, we_i => xb_we,
      addr_i => xb_addr, wdata_i => xb_wdata, sel_i => xb_sel,
      rdata_o => xb_rdata, ack_o => xb_ack, err_o => xb_err);

  gpio_o <= gpio_out(2 downto 0);

end architecture;