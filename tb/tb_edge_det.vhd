--testbench for edge_det
library ieee;
use ieee.std_logic_1164.all;

entity tb_edge_det is
end entity;

architecture sim of tb_edge_det is
    signal clk : std_logic := '0';
    signal rst : std_logic := '0';
    signal d : std_logic := '0';
    signal pulse : std_logic;
begin
    dut : entity work.edge_det port map (clk => clk, rst => rst, d => d, pulse => pulse);

    clk <= not clk after 5 ns;

    process
    begin
        rst <= '1'; wait for 10 ns;
        rst <= '0'; wait for 20 ns;
        d <= '1'; wait for 30 ns;
        d <= '0'; wait for 20 ns;
        wait;
    end process;
end architecture;
