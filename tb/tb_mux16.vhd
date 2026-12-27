--testbench for mux16
library ieee;
use ieee.std_logic_1164.all;

entity tb_mux16 is
end entity;

architecture sim of tb_mux16 is
    signal d : std_logic_vector(15 downto 0) := (others => '0');
    signal sel : std_logic_vector(3 downto 0) := (others => '0');
    signal y : std_logic;
begin
    dut : entity work.mux16 port map (d => d, sel => sel, y => y);

    process
    begin
        d <= "1010110011110000"; sel <= "0000"; wait for 10 ns;
        sel <= "0011"; wait for 10 ns;
        sel <= "0101"; wait for 10 ns;
        sel <= "1010"; wait for 10 ns;
        sel <= "1111"; wait for 10 ns;
        wait;
    end process;
end architecture;
