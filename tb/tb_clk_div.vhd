--testbench for clk_div
library ieee;
use ieee.std_logic_1164.all;

entity tb_clk_div is
end entity;

architecture sim of tb_clk_div is
    signal clk : std_logic := '0';
    signal rst : std_logic := '0';
    signal clk_out : std_logic;
begin
    dut : entity work.clk_div port map (clk => clk, rst => rst, clk_out => clk_out);

    clk <= not clk after 5 ns;

    process
    begin
        rst <= '1'; wait for 10 ns;
        rst <= '0'; wait for 240 ns;
        wait;
    end process;
end architecture;
