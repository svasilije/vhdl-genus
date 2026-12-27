--1 to 16 demultiplexer made of five 1 to 4 demultiplexers
library ieee;
use ieee.std_logic_1164.all;

entity demux16 is
    port (
        d   : in  std_logic;
        sel : in  std_logic_vector(3 downto 0);
        y   : out std_logic_vector(15 downto 0)
    );
end entity;

architecture rtl of demux16 is
    signal t : std_logic_vector(3 downto 0);
begin
    m0 : entity work.demux4 port map (d => d, sel => sel(3 downto 2), y => t);
    m1 : entity work.demux4 port map (d => t(0), sel => sel(1 downto 0), y => y(3 downto 0));
    m2 : entity work.demux4 port map (d => t(1), sel => sel(1 downto 0), y => y(7 downto 4));
    m3 : entity work.demux4 port map (d => t(2), sel => sel(1 downto 0), y => y(11 downto 8));
    m4 : entity work.demux4 port map (d => t(3), sel => sel(1 downto 0), y => y(15 downto 12));
end architecture;
