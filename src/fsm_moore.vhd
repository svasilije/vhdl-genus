--moore fsm that detects 1011, overlapping
library ieee;
use ieee.std_logic_1164.all;

entity fsm_moore is
    port (
        clk, rst, din : in  std_logic;
        detected      : out std_logic
    );
end entity;

architecture rtl of fsm_moore is
    type state_t is (s0, s1, s10, s101, s1011);
    signal state : state_t;
begin
    process (clk, rst)
    begin
        if rst = '1' then
            state <= s0;
        elsif rising_edge(clk) then
            case state is
                when s0 =>
                    if din = '1' then state <= s1;
                    else state <= s0;
                    end if;
                when s1 =>
                    if din = '1' then state <= s1;
                    else state <= s10;
                    end if;
                when s10 =>
                    if din = '1' then state <= s101;
                    else state <= s0;
                    end if;
                when s101 =>
                    if din = '1' then state <= s1011;
                    else state <= s10;
                    end if;
                when s1011 =>
                    if din = '1' then state <= s1;
                    else state <= s10;
                    end if;
            end case;
        end if;
    end process;

    detected <= '1' when state = s1011 else '0';
end architecture;
