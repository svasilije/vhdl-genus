--serial in parallel out shift register, shifts left
library ieee;
use ieee.std_logic_1164.all;

entity shift_sipo is
    port (
        clk, rst, din : in  std_logic;
        q             : out std_logic_vector(3 downto 0)
    );
end entity;

architecture rtl of shift_sipo is
    signal s : std_logic_vector(3 downto 0);
begin
    process (clk, rst)
    begin
        if rst = '1' then
            s <= (others => '0');
        elsif rising_edge(clk) then
            s <= s(2 downto 0) & din;
        end if;
    end process;

    q <= s;
end architecture;
