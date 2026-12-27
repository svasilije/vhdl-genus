--testbench for counter_bcd99
library ieee;
use ieee.std_logic_1164.all;

entity tb_counter_bcd99 is
end entity;

architecture sim of tb_counter_bcd99 is
    signal clk : std_logic := '0';
    signal rst : std_logic := '0';
    signal en : std_logic := '0';
    signal ones : std_logic_vector(3 downto 0);
    signal tens : std_logic_vector(3 downto 0);
begin
    dut : entity work.counter_bcd99 port map (clk => clk, rst => rst, en => en, ones => ones, tens => tens);

    clk <= not clk after 5 ns;

    process
    begin
        rst <= '1'; wait for 10 ns;
        rst <= '0'; en <= '1'; wait for 1050 ns;
        wait;
    end process;
end architecture;
