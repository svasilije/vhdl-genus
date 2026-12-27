--2 to 1 multiplexer
library ieee;
use ieee.std_logic_1164.all;

entity mux2 is
    port (
        d0, d1 : in  std_logic;
        sel    : in  std_logic;
        y      : out std_logic
    );
end entity;

architecture rtl of mux2 is
begin
    y <= d1 when sel = '1' else d0;
end architecture;
