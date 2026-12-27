--full adder made of two half adders
library ieee;
use ieee.std_logic_1164.all;

entity full_adder is
    port (
        a, b, cin : in  std_logic;
        s, cout   : out std_logic
    );
end entity;

architecture rtl of full_adder is
    signal s1, c1, c2 : std_logic;
begin
    h1 : entity work.half_adder port map (a => a, b => b, s => s1, c => c1);
    h2 : entity work.half_adder port map (a => s1, b => cin, s => s, c => c2);
    cout <= c1 or c2;
end architecture;
