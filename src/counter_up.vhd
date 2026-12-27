--4 bit up counter with enable
library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

entity counter_up is
    port (
        clk, rst : in  std_logic;
        en       : in  std_logic;
        q        : out std_logic_vector(3 downto 0)
    );
end entity;

architecture rtl of counter_up is
    signal c : unsigned(3 downto 0);
begin
    process (clk, rst)
    begin
        if rst = '1' then
            c <= (others => '0');
        elsif rising_edge(clk) then
            if en = '1' then
                c <= c + 1;
            end if;
        end if;
    end process;

    q <= std_logic_vector(c);
end architecture;
