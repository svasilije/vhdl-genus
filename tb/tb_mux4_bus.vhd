--testbench for mux4_bus
library ieee;
use ieee.std_logic_1164.all;

entity tb_mux4_bus is
end entity;

architecture sim of tb_mux4_bus is
    signal d0 : std_logic_vector(3 downto 0) := (others => '0');
    signal d1 : std_logic_vector(3 downto 0) := (others => '0');
    signal d2 : std_logic_vector(3 downto 0) := (others => '0');
    signal d3 : std_logic_vector(3 downto 0) := (others => '0');
    signal sel : std_logic_vector(1 downto 0) := (others => '0');
    signal y : std_logic_vector(3 downto 0);
begin
    dut : entity work.mux4_bus port map (d0 => d0, d1 => d1, d2 => d2, d3 => d3, sel => sel, y => y);

    process
    begin
        d0 <= "0001"; d1 <= "0010"; d2 <= "0100"; d3 <= "1000"; sel <= "00"; wait for 10 ns;
        sel <= "01"; wait for 10 ns;
        sel <= "10"; wait for 10 ns;
        sel <= "11"; wait for 10 ns;
        wait;
    end process;
end architecture;
