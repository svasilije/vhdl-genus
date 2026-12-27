--testbench for dec3to8
library ieee;
use ieee.std_logic_1164.all;

entity tb_dec3to8 is
end entity;

architecture sim of tb_dec3to8 is
    signal a : std_logic_vector(2 downto 0) := (others => '0');
    signal en : std_logic := '0';
    signal y : std_logic_vector(7 downto 0);
begin
    dut : entity work.dec3to8 port map (a => a, en => en, y => y);

    process
    begin
        en <= '1'; a <= "000"; wait for 10 ns;
        a <= "011"; wait for 10 ns;
        a <= "100"; wait for 10 ns;
        a <= "111"; wait for 10 ns;
        en <= '0'; wait for 10 ns;
        wait;
    end process;
end architecture;
