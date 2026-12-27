--testbench for parity
library ieee;
use ieee.std_logic_1164.all;

entity tb_parity is
end entity;

architecture sim of tb_parity is
    signal d : std_logic_vector(7 downto 0) := (others => '0');
    signal even : std_logic;
    signal odd : std_logic;
begin
    dut : entity work.parity port map (d => d, even => even, odd => odd);

    process
    begin
        d <= "00000000"; wait for 10 ns;
        d <= "00000001"; wait for 10 ns;
        d <= "10110001"; wait for 10 ns;
        wait;
    end process;
end architecture;
