--4 bit ring counter
library ieee;
use ieee.std_logic_1164.all;

entity counter_ring is
    port (
        clk, rst : in  std_logic;
        q        : out std_logic_vector(3 downto 0)
    );
end entity;

architecture rtl of counter_ring is
    signal s : std_logic_vector(3 downto 0);
begin
    process (clk, rst)
    begin
        if rst = '1' then
            s <= "0001";
        elsif rising_edge(clk) then
            s <= s(2 downto 0) & s(3);
        end if;
    end process;

    q <= s;
end architecture;
