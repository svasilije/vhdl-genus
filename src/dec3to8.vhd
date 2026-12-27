--3 to 8 decoder made of two 2 to 4 decoders
library ieee;
use ieee.std_logic_1164.all;

entity dec3to8 is
    port (
        a  : in  std_logic_vector(2 downto 0);
        en : in  std_logic;
        y  : out std_logic_vector(7 downto 0)
    );
end entity;

architecture rtl of dec3to8 is
    signal en_lo, en_hi : std_logic;
begin
    en_lo <= en and not a(2);
    en_hi <= en and a(2);

    lo : entity work.dec2to4 port map (a => a(1 downto 0), en => en_lo, y => y(3 downto 0));
    hi : entity work.dec2to4 port map (a => a(1 downto 0), en => en_hi, y => y(7 downto 4));
end architecture;
