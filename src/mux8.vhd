--8 to 1 multiplexer
library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

entity mux8 is
    port (
        d   : in  std_logic_vector(7 downto 0);
        sel : in  std_logic_vector(2 downto 0);
        y   : out std_logic
    );
end entity;

architecture rtl of mux8 is
begin
    y <= d(to_integer(unsigned(sel)));
end architecture;
