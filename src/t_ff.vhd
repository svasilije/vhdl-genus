--t flip flop
library ieee;
use ieee.std_logic_1164.all;

entity t_ff is
    port (
        clk, rst, t : in  std_logic;
        q           : out std_logic
    );
end entity;

architecture rtl of t_ff is
    signal s : std_logic;
begin
    process (clk, rst)
    begin
        if rst = '1' then
            s <= '0';
        elsif rising_edge(clk) then
            if t = '1' then
                s <= not s;
            end if;
        end if;
    end process;

    q <= s;
end architecture;
