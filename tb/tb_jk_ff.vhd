--testbench for jk_ff
library ieee;
use ieee.std_logic_1164.all;

entity tb_jk_ff is
end entity;

architecture sim of tb_jk_ff is
    signal clk : std_logic := '0';
    signal rst : std_logic := '0';
    signal j : std_logic := '0';
    signal k : std_logic := '0';
    signal q : std_logic;
begin
    dut : entity work.jk_ff port map (clk => clk, rst => rst, j => j, k => k, q => q);

    clk <= not clk after 5 ns;

    process
    begin
        rst <= '1'; wait for 10 ns;
        rst <= '0'; j <= '1'; wait for 10 ns;
        j <= '0'; k <= '1'; wait for 10 ns;
        j <= '1'; wait for 20 ns;
        j <= '0'; k <= '0'; wait for 20 ns;
        wait;
    end process;
end architecture;
