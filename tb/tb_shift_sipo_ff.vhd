--testbench for shift_sipo_ff
library ieee;
use ieee.std_logic_1164.all;

entity tb_shift_sipo_ff is
end entity;

architecture sim of tb_shift_sipo_ff is
    signal clk : std_logic := '0';
    signal rst : std_logic := '0';
    signal din : std_logic := '0';
    signal q : std_logic_vector(3 downto 0);
begin
    dut : entity work.shift_sipo_ff port map (clk => clk, rst => rst, din => din, q => q);

    clk <= not clk after 5 ns;

    process
    begin
        rst <= '1'; wait for 10 ns;
        rst <= '0'; din <= '1'; wait for 10 ns;
        din <= '0'; wait for 10 ns;
        din <= '1'; wait for 20 ns;
        wait;
    end process;
end architecture;
