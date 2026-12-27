--testbench for rom8x8
library ieee;
use ieee.std_logic_1164.all;

entity tb_rom8x8 is
end entity;

architecture sim of tb_rom8x8 is
    signal addr : std_logic_vector(2 downto 0) := (others => '0');
    signal data : std_logic_vector(7 downto 0);
begin
    dut : entity work.rom8x8 port map (addr => addr, data => data);

    process
    begin
        addr <= "000"; wait for 10 ns;
        addr <= "001"; wait for 10 ns;
        addr <= "010"; wait for 10 ns;
        addr <= "111"; wait for 10 ns;
        wait;
    end process;
end architecture;
