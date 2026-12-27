--adder subtractor, sub = 0 gives a+b, sub = 1 gives a-b
library ieee;
use ieee.std_logic_1164.all;

entity add_sub is
    port (
        a, b : in  std_logic_vector(3 downto 0);
        sub  : in  std_logic;
        s    : out std_logic_vector(3 downto 0);
        cout : out std_logic
    );
end entity;

architecture rtl of add_sub is
    signal b_x : std_logic_vector(3 downto 0);
begin
    --twos complement: invert b and add 1
    b_x(0) <= b(0) xor sub;
    b_x(1) <= b(1) xor sub;
    b_x(2) <= b(2) xor sub;
    b_x(3) <= b(3) xor sub;
    add : entity work.adder4 port map (a => a, b => b_x, cin => sub, s => s, cout => cout);
end architecture;
