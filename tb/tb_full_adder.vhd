--testbench for full_adder
library ieee;
use ieee.std_logic_1164.all;

entity tb_full_adder is
end entity;

architecture sim of tb_full_adder is
    signal a : std_logic := '0';
    signal b : std_logic := '0';
    signal cin : std_logic := '0';
    signal s : std_logic;
    signal cout : std_logic;
begin
    dut : entity work.full_adder port map (a => a, b => b, cin => cin, s => s, cout => cout);

    process
    begin
        a <= '0'; b <= '0'; cin <= '0'; wait for 10 ns;
        cin <= '1'; wait for 10 ns;
        a <= '1'; wait for 10 ns;
        b <= '1'; wait for 10 ns;
        cin <= '0'; wait for 10 ns;
        wait;
    end process;
end architecture;
