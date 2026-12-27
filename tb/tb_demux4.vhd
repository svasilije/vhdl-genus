--testbench for demux4
library ieee;
use ieee.std_logic_1164.all;

entity tb_demux4 is
end entity;

architecture sim of tb_demux4 is
    signal d : std_logic := '0';
    signal sel : std_logic_vector(1 downto 0) := (others => '0');
    signal y : std_logic_vector(3 downto 0);
begin
    dut : entity work.demux4 port map (d => d, sel => sel, y => y);

    process
    begin
        d <= '1'; sel <= "00"; wait for 10 ns;
        sel <= "01"; wait for 10 ns;
        sel <= "10"; wait for 10 ns;
        sel <= "11"; wait for 10 ns;
        d <= '0'; wait for 10 ns;
        wait;
    end process;
end architecture;
