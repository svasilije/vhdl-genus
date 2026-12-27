--8 x 8 rom
library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

entity rom8x8 is
    port (
        addr : in  std_logic_vector(2 downto 0);
        data : out std_logic_vector(7 downto 0)
    );
end entity;

architecture rtl of rom8x8 is
    type rom_t is array (0 to 7) of std_logic_vector(7 downto 0);
    constant ROM : rom_t := (x"01", x"02", x"04", x"08", x"10", x"20", x"40", x"80");
begin
    data <= ROM(to_integer(unsigned(addr)));
end architecture;
