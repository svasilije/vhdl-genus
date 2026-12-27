--4 bit alu: 000 add, 001 sub, 010 and, 011 or, 100 xor, 101 not a, 110 shift left, 111 shift right
library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

entity alu is
    port (
        a, b : in  std_logic_vector(3 downto 0);
        op   : in  std_logic_vector(2 downto 0);
        y    : out std_logic_vector(3 downto 0);
        zero : out std_logic
    );
end entity;

architecture rtl of alu is
    signal r : std_logic_vector(3 downto 0);
begin
    process (a, b, op)
    begin
        case op is
            when "000"  => r <= std_logic_vector(unsigned(a) + unsigned(b));
            when "001"  => r <= std_logic_vector(unsigned(a) - unsigned(b));
            when "010"  => r <= a and b;
            when "011"  => r <= a or b;
            when "100"  => r <= a xor b;
            when "101"  => r <= not a;
            when "110"  => r <= a(2 downto 0) & '0';
            when others => r <= '0' & a(3 downto 1);
        end case;
    end process;

    y    <= r;
    zero <= '1' when r = "0000" else '0';
end architecture;
