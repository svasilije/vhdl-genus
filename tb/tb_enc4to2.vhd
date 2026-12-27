--testbench for enc4to2
library ieee;
use ieee.std_logic_1164.all;

entity tb_enc4to2 is
end entity;

architecture sim of tb_enc4to2 is
    signal d : std_logic_vector(3 downto 0) := (others => '0');
    signal y : std_logic_vector(1 downto 0);
begin
    dut : entity work.enc4to2 port map (d => d, y => y);

    process
    begin
        d <= "0001"; wait for 10 ns;
        d <= "0010"; wait for 10 ns;
        d <= "0100"; wait for 10 ns;
        d <= "1000"; wait for 10 ns;
        wait;
    end process;
end architecture;
