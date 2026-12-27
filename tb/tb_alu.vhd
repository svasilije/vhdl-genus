--testbench for alu
library ieee;
use ieee.std_logic_1164.all;

entity tb_alu is
end entity;

architecture sim of tb_alu is
    signal a : std_logic_vector(3 downto 0) := (others => '0');
    signal b : std_logic_vector(3 downto 0) := (others => '0');
    signal op : std_logic_vector(2 downto 0) := (others => '0');
    signal y : std_logic_vector(3 downto 0);
    signal zero : std_logic;
begin
    dut : entity work.alu port map (a => a, b => b, op => op, y => y, zero => zero);

    process
    begin
        a <= "0110"; b <= "0011"; op <= "000"; wait for 10 ns;
        op <= "001"; wait for 10 ns;
        op <= "010"; wait for 10 ns;
        op <= "011"; wait for 10 ns;
        op <= "100"; wait for 10 ns;
        op <= "101"; wait for 10 ns;
        op <= "110"; wait for 10 ns;
        op <= "111"; wait for 10 ns;
        wait;
    end process;
end architecture;
