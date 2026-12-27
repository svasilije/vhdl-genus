--divides the clock by 8
library ieee;
use ieee.std_logic_1164.all;

entity clk_div is
    port (
        clk, rst : in  std_logic;
        clk_out  : out std_logic
    );
end entity;

architecture rtl of clk_div is
    signal c : integer range 0 to 3;
    signal s : std_logic;
begin
    process (clk, rst)
    begin
        if rst = '1' then
            c <= 0;
            s <= '0';
        elsif rising_edge(clk) then
            if c = 3 then
                c <= 0;
                s <= not s;
            else
                c <= c + 1;
            end if;
        end if;
    end process;

    clk_out <= s;
end architecture;
