--d flip flop with synchronous reset and enable
library ieee;
use ieee.std_logic_1164.all;

entity d_ff_sync is
    port (
        clk, rst, en, d : in  std_logic;
        q               : out std_logic
    );
end entity;

architecture rtl of d_ff_sync is
begin
    process (clk)
    begin
        if rising_edge(clk) then
            if rst = '1' then
                q <= '0';
            elsif en = '1' then
                q <= d;
            end if;
        end if;
    end process;
end architecture;
