--16 bit adder made of four 4 bit adders
library ieee;
use ieee.std_logic_1164.all;

entity adder16 is
    port (
        a, b : in  std_logic_vector(15 downto 0);
        cin  : in  std_logic;
        s    : out std_logic_vector(15 downto 0);
        cout : out std_logic
    );
end entity;

architecture rtl of adder16 is
    signal c1, c2, c3 : std_logic;
begin
    a0 : entity work.adder4 port map (a => a(3 downto 0), b => b(3 downto 0), cin => cin, s => s(3 downto 0), cout => c1);
    a1 : entity work.adder4 port map (a => a(7 downto 4), b => b(7 downto 4), cin => c1, s => s(7 downto 4), cout => c2);
    a2 : entity work.adder4 port map (a => a(11 downto 8), b => b(11 downto 8), cin => c2, s => s(11 downto 8), cout => c3);
    a3 : entity work.adder4 port map (a => a(15 downto 12), b => b(15 downto 12), cin => c3, s => s(15 downto 12), cout => cout);
end architecture;
