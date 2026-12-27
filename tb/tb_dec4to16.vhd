--testbench for dec4to16
library ieee;
use ieee.std_logic_1164.all;

entity tb_dec4to16 is
end entity;

architecture sim of tb_dec4to16 is
    signal a : std_logic_vector(3 downto 0) := (others => '0');
    signal en : std_logic := '0';
    signal y : std_logic_vector(15 downto 0);
begin
    dut : entity work.dec4to16 port map (a => a, en => en, y => y);

    process
    begin
        en <= '1'; a <= "0000"; wait for 10 ns;
        a <= "0101"; wait for 10 ns;
        a <= "1010"; wait for 10 ns;
        a <= "1111"; wait for 10 ns;
        en <= '0'; wait for 10 ns;
        wait;
    end process;
end architecture;
