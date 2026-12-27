--4 bit johnson counter
library ieee;
use ieee.std_logic_1164.all;

entity counter_johnson is
    port (
        clk, rst : in  std_logic;
        q        : out std_logic_vector(3 downto 0)
    );
end entity;

architecture rtl of counter_johnson is
    signal s : std_logic_vector(3 downto 0);
begin
    process (clk, rst)
    begin
        if rst = '1' then
            s <= "0000";
        elsif rising_edge(clk) then
            s <= s(2 downto 0) & (not s(3));
        end if;
    end process;

    q <= s;
end architecture;
