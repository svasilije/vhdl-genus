--testbench for counter_mod
library ieee;
use ieee.std_logic_1164.all;

entity tb_counter_mod is
end entity;

architecture sim of tb_counter_mod is
    signal clk : std_logic := '0';
    signal rst : std_logic := '0';
    signal en : std_logic := '0';
    signal q : std_logic_vector(3 downto 0);
    signal tc : std_logic;
begin
    dut : entity work.counter_mod port map (clk => clk, rst => rst, en => en, q => q, tc => tc);

    clk <= not clk after 5 ns;

    process
    begin
        rst <= '1'; wait for 10 ns;
        rst <= '0'; en <= '1'; wait for 120 ns;
        wait;
    end process;
end architecture;
