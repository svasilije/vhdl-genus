--testbench for mux8
library ieee;
use ieee.std_logic_1164.all;

entity tb_mux8 is
end entity;

architecture sim of tb_mux8 is
    signal d : std_logic_vector(7 downto 0) := (others => '0');
    signal sel : std_logic_vector(2 downto 0) := (others => '0');
    signal y : std_logic;
begin
    dut : entity work.mux8 port map (d => d, sel => sel, y => y);

    process
    begin
        d <= "10110010"; sel <= "000"; wait for 10 ns;
        sel <= "001"; wait for 10 ns;
        sel <= "010"; wait for 10 ns;
        sel <= "011"; wait for 10 ns;
        sel <= "100"; wait for 10 ns;
        sel <= "101"; wait for 10 ns;
        sel <= "110"; wait for 10 ns;
        sel <= "111"; wait for 10 ns;
        wait;
    end process;
end architecture;
