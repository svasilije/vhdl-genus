--tristate buffer
library ieee;
use ieee.std_logic_1164.all;

entity tristate is
    port (
        d  : in  std_logic;
        en : in  std_logic;
        y  : out std_logic
    );
end entity;

architecture rtl of tristate is
begin
    y <= d when en = '1' else 'Z';
end architecture;
