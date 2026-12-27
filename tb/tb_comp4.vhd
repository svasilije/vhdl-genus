--testbench for comp4
library ieee;
use ieee.std_logic_1164.all;

entity tb_comp4 is
end entity;

architecture sim of tb_comp4 is
    signal a : std_logic_vector(3 downto 0) := (others => '0');
    signal b : std_logic_vector(3 downto 0) := (others => '0');
    signal gt : std_logic;
    signal eq : std_logic;
    signal lt : std_logic;
begin
    dut : entity work.comp4 port map (a => a, b => b, gt => gt, eq => eq, lt => lt);

    process
    begin
        a <= "0101"; b <= "0011"; wait for 10 ns;
        b <= "0101"; wait for 10 ns;
        b <= "1000"; wait for 10 ns;
        wait;
    end process;
end architecture;
