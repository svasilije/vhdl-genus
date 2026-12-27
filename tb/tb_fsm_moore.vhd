--testbench for fsm_moore
library ieee;
use ieee.std_logic_1164.all;

entity tb_fsm_moore is
end entity;

architecture sim of tb_fsm_moore is
    signal clk : std_logic := '0';
    signal rst : std_logic := '0';
    signal din : std_logic := '0';
    signal detected : std_logic;
begin
    dut : entity work.fsm_moore port map (clk => clk, rst => rst, din => din, detected => detected);

    clk <= not clk after 5 ns;

    process
    begin
        rst <= '1'; wait for 10 ns;
        rst <= '0'; din <= '1'; wait for 10 ns;
        din <= '0'; wait for 10 ns;
        din <= '1'; wait for 10 ns;
        din <= '1'; wait for 10 ns;
        din <= '0'; wait for 10 ns;
        din <= '1'; wait for 10 ns;
        din <= '1'; wait for 10 ns;
        wait;
    end process;
end architecture;
