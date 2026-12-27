--testbench for add_sub
library ieee;
use ieee.std_logic_1164.all;

entity tb_add_sub is
end entity;

architecture sim of tb_add_sub is
    signal a : std_logic_vector(3 downto 0) := (others => '0');
    signal b : std_logic_vector(3 downto 0) := (others => '0');
    signal sub : std_logic := '0';
    signal s : std_logic_vector(3 downto 0);
    signal cout : std_logic;
begin
    dut : entity work.add_sub port map (a => a, b => b, sub => sub, s => s, cout => cout);

    process
    begin
        a <= "0111"; b <= "0010"; sub <= '0'; wait for 10 ns;
        sub <= '1'; wait for 10 ns;
        a <= "0010"; b <= "0111"; wait for 10 ns;
        wait;
    end process;
end architecture;
