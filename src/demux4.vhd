--1 to 4 demultiplexer
library ieee;
use ieee.std_logic_1164.all;

entity demux4 is
    port (
        d   : in  std_logic;
        sel : in  std_logic_vector(1 downto 0);
        y   : out std_logic_vector(3 downto 0)
    );
end entity;

architecture rtl of demux4 is
begin
    y(0) <= d when sel = "00" else '0';
    y(1) <= d when sel = "01" else '0';
    y(2) <= d when sel = "10" else '0';
    y(3) <= d when sel = "11" else '0';
end architecture;
