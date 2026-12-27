--16 to 1 multiplexer made of five 4 to 1 multiplexers
library ieee;
use ieee.std_logic_1164.all;

entity mux16 is
    port (
        d   : in  std_logic_vector(15 downto 0);
        sel : in  std_logic_vector(3 downto 0);
        y   : out std_logic
    );
end entity;

architecture rtl of mux16 is
    signal t : std_logic_vector(3 downto 0);
begin
    m0 : entity work.mux4 port map (d => d(3 downto 0), sel => sel(1 downto 0), y => t(0));
    m1 : entity work.mux4 port map (d => d(7 downto 4), sel => sel(1 downto 0), y => t(1));
    m2 : entity work.mux4 port map (d => d(11 downto 8), sel => sel(1 downto 0), y => t(2));
    m3 : entity work.mux4 port map (d => d(15 downto 12), sel => sel(1 downto 0), y => t(3));
    m4 : entity work.mux4 port map (d => t, sel => sel(3 downto 2), y => y);
end architecture;
