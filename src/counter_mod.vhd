--mod 10 counter, counts 0 to 9, tc is high on the last value
library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

entity counter_mod is
    port (
        clk, rst : in  std_logic;
        en       : in  std_logic;
        q        : out std_logic_vector(3 downto 0);
        tc       : out std_logic
    );
end entity;

architecture rtl of counter_mod is
    signal c : unsigned(3 downto 0);
begin
    process (clk, rst)
    begin
        if rst = '1' then
            c <= (others => '0');
        elsif rising_edge(clk) then
            if en = '1' then
                if c = "1001" then
                    c <= (others => '0');
                else
                    c <= c + 1;
                end if;
            end if;
        end if;
    end process;

    q  <= std_logic_vector(c);
    tc <= '1' when c = "1001" else '0';
end architecture;
