--testbench for demux2
library ieee;
use ieee.std_logic_1164.all;

entity tb_demux2 is
end entity;

architecture sim of tb_demux2 is
    signal d : std_logic := '0';
    signal sel : std_logic := '0';
    signal y0 : std_logic;
    signal y1 : std_logic;
begin
    dut : entity work.demux2 port map (d => d, sel => sel, y0 => y0, y1 => y1);

    process
    begin
        d <= '1'; sel <= '0'; wait for 10 ns;
        sel <= '1'; wait for 10 ns;
        d <= '0'; wait for 10 ns;
        wait;
    end process;
end architecture;
