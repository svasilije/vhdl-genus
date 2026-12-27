--testbench for shift_piso
library ieee;
use ieee.std_logic_1164.all;

entity tb_shift_piso is
end entity;

architecture sim of tb_shift_piso is
    signal clk : std_logic := '0';
    signal rst : std_logic := '0';
    signal load : std_logic := '0';
    signal d : std_logic_vector(3 downto 0) := (others => '0');
    signal dout : std_logic;
begin
    dut : entity work.shift_piso port map (clk => clk, rst => rst, load => load, d => d, dout => dout);

    clk <= not clk after 5 ns;

    process
    begin
        rst <= '1'; wait for 10 ns;
        rst <= '0'; load <= '1'; d <= "1010"; wait for 10 ns;
        load <= '0'; wait for 40 ns;
        wait;
    end process;
end architecture;
