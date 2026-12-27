--testbench for adder16
library ieee;
use ieee.std_logic_1164.all;

entity tb_adder16 is
end entity;

architecture sim of tb_adder16 is
    signal a : std_logic_vector(15 downto 0) := (others => '0');
    signal b : std_logic_vector(15 downto 0) := (others => '0');
    signal cin : std_logic := '0';
    signal s : std_logic_vector(15 downto 0);
    signal cout : std_logic;
begin
    dut : entity work.adder16 port map (a => a, b => b, cin => cin, s => s, cout => cout);

    process
    begin
        a <= "0000000011111111"; b <= "0000000000000001"; cin <= '0'; wait for 10 ns;
        a <= "1111111111111111"; wait for 10 ns;
        cin <= '1'; wait for 10 ns;
        wait;
    end process;
end architecture;
