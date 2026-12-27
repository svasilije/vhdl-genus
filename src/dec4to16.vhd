--4 to 16 decoder made of five 2 to 4 decoders
library ieee;
use ieee.std_logic_1164.all;

entity dec4to16 is
    port (
        a  : in  std_logic_vector(3 downto 0);
        en : in  std_logic;
        y  : out std_logic_vector(15 downto 0)
    );
end entity;

architecture rtl of dec4to16 is
    signal t : std_logic_vector(3 downto 0);
begin
    d0 : entity work.dec2to4 port map (a => a(3 downto 2), en => en, y => t);
    d1 : entity work.dec2to4 port map (a => a(1 downto 0), en => t(0), y => y(3 downto 0));
    d2 : entity work.dec2to4 port map (a => a(1 downto 0), en => t(1), y => y(7 downto 4));
    d3 : entity work.dec2to4 port map (a => a(1 downto 0), en => t(2), y => y(11 downto 8));
    d4 : entity work.dec2to4 port map (a => a(1 downto 0), en => t(3), y => y(15 downto 12));
end architecture;
