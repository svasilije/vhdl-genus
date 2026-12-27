--testbench for bcd_7seg
library ieee;
use ieee.std_logic_1164.all;

entity tb_bcd_7seg is
end entity;

architecture sim of tb_bcd_7seg is
    signal bcd : std_logic_vector(3 downto 0) := (others => '0');
    signal seg : std_logic_vector(6 downto 0);
begin
    dut : entity work.bcd_7seg port map (bcd => bcd, seg => seg);

    process
    begin
        bcd <= "0000"; wait for 10 ns;
        bcd <= "0001"; wait for 10 ns;
        bcd <= "0101"; wait for 10 ns;
        bcd <= "1001"; wait for 10 ns;
        bcd <= "1111"; wait for 10 ns;
        wait;
    end process;
end architecture;
