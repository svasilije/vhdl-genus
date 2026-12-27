--parity generator for 8 bits
library ieee;
use ieee.std_logic_1164.all;

entity parity is
    port (
        d    : in  std_logic_vector(7 downto 0);
        even : out std_logic;
        odd  : out std_logic
    );
end entity;

architecture rtl of parity is
    signal p : std_logic;
begin
    p <= d(0) xor d(1) xor d(2) xor d(3) xor d(4) xor d(5) xor d(6) xor d(7);
    even <= p;
    odd  <= not p;
end architecture;
