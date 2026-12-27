--jk flip flop
library ieee;
use ieee.std_logic_1164.all;

entity jk_ff is
    port (
        clk, rst, j, k : in  std_logic;
        q              : out std_logic
    );
end entity;

architecture rtl of jk_ff is
    signal s : std_logic;
begin
    process (clk, rst)
    begin
        if rst = '1' then
            s <= '0';
        elsif rising_edge(clk) then
            if j = '1' and k = '1' then
                s <= not s;
            elsif j = '1' then
                s <= '1';
            elsif k = '1' then
                s <= '0';
            end if;
        end if;
    end process;

    q <= s;
end architecture;
