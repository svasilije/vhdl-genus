--testbench for reg8
library ieee;
use ieee.std_logic_1164.all;

entity tb_reg8 is
end entity;

architecture sim of tb_reg8 is
    signal clk : std_logic := '0';
    signal rst : std_logic := '0';
    signal en : std_logic := '0';
    signal d : std_logic_vector(7 downto 0) := (others => '0');
    signal q : std_logic_vector(7 downto 0);
begin
    dut : entity work.reg8 port map (clk => clk, rst => rst, en => en, d => d, q => q);

    clk <= not clk after 5 ns;

    process
    begin
        rst <= '1'; wait for 10 ns;
        rst <= '0'; en <= '1'; d <= "10100101"; wait for 10 ns;
        en <= '0'; d <= "00111100"; wait for 10 ns;
        wait;
    end process;
end architecture;
