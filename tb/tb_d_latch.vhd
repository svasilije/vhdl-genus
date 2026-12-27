--testbench for d_latch
library ieee;
use ieee.std_logic_1164.all;

entity tb_d_latch is
end entity;

architecture sim of tb_d_latch is
    signal d : std_logic := '0';
    signal en : std_logic := '0';
    signal q : std_logic;
begin
    dut : entity work.d_latch port map (d => d, en => en, q => q);

    process
    begin
        en <= '1'; d <= '1'; wait for 10 ns;
        en <= '0'; wait for 10 ns;
        d <= '0'; wait for 10 ns;
        en <= '1'; wait for 10 ns;
        wait;
    end process;
end architecture;
