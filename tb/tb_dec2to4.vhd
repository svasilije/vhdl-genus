--testbench for dec2to4
library ieee;
use ieee.std_logic_1164.all;

entity tb_dec2to4 is
end entity;

architecture sim of tb_dec2to4 is
    signal a : std_logic_vector(1 downto 0) := (others => '0');
    signal en : std_logic := '0';
    signal y : std_logic_vector(3 downto 0);
begin
    dut : entity work.dec2to4 port map (a => a, en => en, y => y);

    process
    begin
        en <= '1'; a <= "00"; wait for 10 ns;
        a <= "01"; wait for 10 ns;
        a <= "10"; wait for 10 ns;
        a <= "11"; wait for 10 ns;
        en <= '0'; wait for 10 ns;
        wait;
    end process;
end architecture;
