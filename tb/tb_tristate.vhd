--testbench for tristate
library ieee;
use ieee.std_logic_1164.all;

entity tb_tristate is
end entity;

architecture sim of tb_tristate is
    signal d : std_logic := '0';
    signal en : std_logic := '0';
    signal y : std_logic;
begin
    dut : entity work.tristate port map (d => d, en => en, y => y);

    process
    begin
        d <= '1'; en <= '0'; wait for 10 ns;
        en <= '1'; wait for 10 ns;
        d <= '0'; wait for 10 ns;
        wait;
    end process;
end architecture;
