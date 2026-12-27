--4 bit up down counter with parallel load
library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

entity counter_updown is
    port (
        clk, rst : in  std_logic;
        load, en : in  std_logic;
        up       : in  std_logic;
        d        : in  std_logic_vector(3 downto 0);
        q        : out std_logic_vector(3 downto 0)
    );
end entity;

architecture rtl of counter_updown is
    signal c : unsigned(3 downto 0);
begin
    process (clk, rst)
    begin
        if rst = '1' then
            c <= (others => '0');
        elsif rising_edge(clk) then
            if load = '1' then
                c <= unsigned(d);
            elsif en = '1' then
                if up = '1' then
                    c <= c + 1;
                else
                    c <= c - 1;
                end if;
            end if;
        end if;
    end process;

    q <= std_logic_vector(c);
end architecture;
