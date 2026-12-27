--testbench for comp8
library ieee;
use ieee.std_logic_1164.all;

entity tb_comp8 is
end entity;

architecture sim of tb_comp8 is
    signal a : std_logic_vector(7 downto 0) := (others => '0');
    signal b : std_logic_vector(7 downto 0) := (others => '0');
    signal gt : std_logic;
    signal eq : std_logic;
    signal lt : std_logic;
begin
    dut : entity work.comp8 port map (a => a, b => b, gt => gt, eq => eq, lt => lt);

    process
    begin
        a <= "01010000"; b <= "00110000"; wait for 10 ns;
        b <= "01010000"; wait for 10 ns;
        b <= "01010001"; wait for 10 ns;
        wait;
    end process;
end architecture;
