--testbench for d_ff
library ieee;
use ieee.std_logic_1164.all;

entity tb_d_ff is
end entity;

architecture sim of tb_d_ff is
    signal clk : std_logic := '0';
    signal rst : std_logic := '0';
    signal d : std_logic := '0';
    signal q : std_logic;
begin
    dut : entity work.d_ff port map (clk => clk, rst => rst, d => d, q => q);

    clk <= not clk after 5 ns;

    process
    begin
        rst <= '1'; wait for 10 ns;
        rst <= '0'; d <= '1'; wait for 10 ns;
        d <= '0'; wait for 10 ns;
        wait;
    end process;
end architecture;
