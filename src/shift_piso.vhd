--parallel in serial out shift register, msb goes out first
library ieee;
use ieee.std_logic_1164.all;

entity shift_piso is
    port (
        clk, rst, load : in  std_logic;
        d              : in  std_logic_vector(3 downto 0);
        dout           : out std_logic
    );
end entity;

architecture rtl of shift_piso is
    signal s : std_logic_vector(3 downto 0);
begin
    process (clk, rst)
    begin
        if rst = '1' then
            s <= (others => '0');
        elsif rising_edge(clk) then
            if load = '1' then
                s <= d;
            else
                s <= s(2 downto 0) & '0';
            end if;
        end if;
    end process;

    dout <= s(3);
end architecture;
