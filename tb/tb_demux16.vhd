--testbench for demux16
library ieee;
use ieee.std_logic_1164.all;

entity tb_demux16 is
end entity;

architecture sim of tb_demux16 is
    signal d : std_logic := '0';
    signal sel : std_logic_vector(3 downto 0) := (others => '0');
    signal y : std_logic_vector(15 downto 0);
begin
    dut : entity work.demux16 port map (d => d, sel => sel, y => y);

    process
    begin
        d <= '1'; sel <= "0000"; wait for 10 ns;
        sel <= "0101"; wait for 10 ns;
        sel <= "1010"; wait for 10 ns;
        sel <= "1111"; wait for 10 ns;
        d <= '0'; wait for 10 ns;
        wait;
    end process;
end architecture;
