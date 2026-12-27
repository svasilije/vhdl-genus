--universal shift register: 00 hold, 01 right, 10 left, 11 load
library ieee;
use ieee.std_logic_1164.all;

entity shift_univ is
    port (
        clk, rst     : in  std_logic;
        mode         : in  std_logic_vector(1 downto 0);
        sin_l, sin_r : in  std_logic;
        d            : in  std_logic_vector(3 downto 0);
        q            : out std_logic_vector(3 downto 0)
    );
end entity;

architecture rtl of shift_univ is
    signal s : std_logic_vector(3 downto 0);
begin
    process (clk, rst)
    begin
        if rst = '1' then
            s <= (others => '0');
        elsif rising_edge(clk) then
            case mode is
                when "01"   => s <= sin_l & s(3 downto 1);
                when "10"   => s <= s(2 downto 0) & sin_r;
                when "11"   => s <= d;
                when others => null;
            end case;
        end if;
    end process;

    q <= s;
end architecture;
