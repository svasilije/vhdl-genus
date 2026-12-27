--testbench for half_adder
library ieee;
use ieee.std_logic_1164.all;

entity tb_half_adder is
end entity;

architecture sim of tb_half_adder is
    signal a : std_logic := '0';
    signal b : std_logic := '0';
    signal s : std_logic;
    signal c : std_logic;
begin
    dut : entity work.half_adder port map (a => a, b => b, s => s, c => c);

    process
    begin
        a <= '0'; b <= '0'; wait for 10 ns;
        b <= '1'; wait for 10 ns;
        a <= '1'; b <= '0'; wait for 10 ns;
        b <= '1'; wait for 10 ns;
        wait;
    end process;
end architecture;
