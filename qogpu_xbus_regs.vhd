library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

-- Temporary register bank. Same ports as the passing scratch module.
entity qogpu_xbus_regs is
  port (clk, rst_n, cyc_i, stb_i, we_i : in std_ulogic;
    addr_i, wdata_i : in std_ulogic_vector(31 downto 0);
    sel_i : in std_ulogic_vector(3 downto 0);
    rdata_o : out std_ulogic_vector(31 downto 0);
    ack_o, err_o : out std_ulogic);
end entity;

architecture rtl of qogpu_xbus_regs is
  -- Word indices: scratch, V0x, V0y, V1x, V1y, V2x, V2y, color.
  type regs_t is array (0 to 7) of std_ulogic_vector(31 downto 0);
  signal regs : regs_t;
begin
  process(clk)
    variable index_v : natural range 0 to 7;
  begin
    if rising_edge(clk) then
      ack_o <= '0'; err_o <= '0'; rdata_o <= (others => '0');
      if rst_n = '0' then
        regs <= (others => (others => '0'));
      elsif cyc_i = '1' and stb_i = '1' then
        -- Decode exactly 0x90000000 through 0x9000001C, aligned.
        if addr_i(31 downto 5) = std_ulogic_vector(to_unsigned(16#4800000#,27))
           and addr_i(1 downto 0) = "00" then
          index_v := to_integer(unsigned(addr_i(4 downto 2)));
          if we_i = '1' then
            for lane in 0 to 3 loop
              if sel_i(lane) = '1' then
                regs(index_v)(8*lane+7 downto 8*lane) <=
                  wdata_i(8*lane+7 downto 8*lane);
              end if;
            end loop;
          else
            rdata_o <= regs(index_v);
          end if;
          ack_o <= '1';
        else
          err_o <= '1';
        end if;
      end if;
    end if;
  end process;
end architecture;
