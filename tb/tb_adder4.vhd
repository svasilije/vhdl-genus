--testbench for adder4
library ieee;
use ieee.std_logic_1164.all;

entity tb_adder4 is
end entity;

architecture sim of tb_adder4 is
    signal a : std_logic_vector(3 downto 0) := (others => '0');
    signal b : std_logic_vector(3 downto 0) := (others => '0');
    signal cin : std_logic := '0';
    signal s : std_logic_vector(3 downto 0);
    signal cout : std_logic;
begin
    dut : entity work.adder4 port map (a => a, b => b, cin => cin, s => s, cout => cout);

    process
    begin
        a <= "0011"; b <= "0100"; cin <= '0'; wait for 10 ns;
        cin <= '1'; wait for 10 ns;
        a <= "1111"; b <= "0001"; cin <= '0'; wait for 10 ns;
        wait;
    end process;
end architecture;
