--1 to 2 demultiplexer
library ieee;
use ieee.std_logic_1164.all;

entity demux2 is
    port (
        d      : in  std_logic;
        sel    : in  std_logic;
        y0, y1 : out std_logic
    );
end entity;

architecture rtl of demux2 is
begin
    y0 <= d and not sel;
    y1 <= d and sel;
end architecture;
