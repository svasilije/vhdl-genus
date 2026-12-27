--testbench for t_ff
library ieee;
use ieee.std_logic_1164.all;

entity tb_t_ff is
end entity;

architecture sim of tb_t_ff is
    signal clk : std_logic := '0';
    signal rst : std_logic := '0';
    signal t : std_logic := '0';
    signal q : std_logic;
begin
    dut : entity work.t_ff port map (clk => clk, rst => rst, t => t, q => q);

    clk <= not clk after 5 ns;

    process
    begin
        rst <= '1'; wait for 10 ns;
        rst <= '0'; t <= '1'; wait for 40 ns;
        t <= '0'; wait for 20 ns;
        wait;
    end process;
end architecture;
