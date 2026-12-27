--testbench for mux2
library ieee;
use ieee.std_logic_1164.all;

entity tb_mux2 is
end entity;

architecture sim of tb_mux2 is
    signal d0 : std_logic := '0';
    signal d1 : std_logic := '0';
    signal sel : std_logic := '0';
    signal y : std_logic;
begin
    dut : entity work.mux2 port map (d0 => d0, d1 => d1, sel => sel, y => y);

    process
    begin
        d0 <= '0'; d1 <= '1'; sel <= '0'; wait for 10 ns;
        sel <= '1'; wait for 10 ns;
        d0 <= '1'; d1 <= '0'; sel <= '0'; wait for 10 ns;
        sel <= '1'; wait for 10 ns;
        wait;
    end process;
end architecture;
