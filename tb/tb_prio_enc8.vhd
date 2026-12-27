--testbench for prio_enc8
library ieee;
use ieee.std_logic_1164.all;

entity tb_prio_enc8 is
end entity;

architecture sim of tb_prio_enc8 is
    signal d : std_logic_vector(7 downto 0) := (others => '0');
    signal y : std_logic_vector(2 downto 0);
    signal valid : std_logic;
begin
    dut : entity work.prio_enc8 port map (d => d, y => y, valid => valid);

    process
    begin
        d <= "00000000"; wait for 10 ns;
        d <= "00000001"; wait for 10 ns;
        d <= "00010110"; wait for 10 ns;
        d <= "10000001"; wait for 10 ns;
        wait;
    end process;
end architecture;
