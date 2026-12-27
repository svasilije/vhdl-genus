--testbench for shift_univ
library ieee;
use ieee.std_logic_1164.all;

entity tb_shift_univ is
end entity;

architecture sim of tb_shift_univ is
    signal clk : std_logic := '0';
    signal rst : std_logic := '0';
    signal mode : std_logic_vector(1 downto 0) := (others => '0');
    signal sin_l : std_logic := '0';
    signal sin_r : std_logic := '0';
    signal d : std_logic_vector(3 downto 0) := (others => '0');
    signal q : std_logic_vector(3 downto 0);
begin
    dut : entity work.shift_univ port map (clk => clk, rst => rst, mode => mode, sin_l => sin_l, sin_r => sin_r, d => d, q => q);

    clk <= not clk after 5 ns;

    process
    begin
        rst <= '1'; wait for 10 ns;
        rst <= '0'; mode <= "11"; d <= "0110"; wait for 10 ns;
        mode <= "01"; sin_l <= '1'; wait for 10 ns;
        mode <= "10"; sin_r <= '0'; wait for 10 ns;
        mode <= "00"; wait for 10 ns;
        wait;
    end process;
end architecture;
