--testbench for counter_ring
library ieee;
use ieee.std_logic_1164.all;

entity tb_counter_ring is
end entity;

architecture sim of tb_counter_ring is
    signal clk : std_logic := '0';
    signal rst : std_logic := '0';
    signal q : std_logic_vector(3 downto 0);
begin
    dut : entity work.counter_ring port map (clk => clk, rst => rst, q => q);

    clk <= not clk after 5 ns;

    process
    begin
        rst <= '1'; wait for 10 ns;
        rst <= '0'; wait for 60 ns;
        wait;
    end process;
end architecture;
