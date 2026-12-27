--8 to 3 priority encoder, highest bit wins
library ieee;
use ieee.std_logic_1164.all;

entity prio_enc8 is
    port (
        d     : in  std_logic_vector(7 downto 0);
        y     : out std_logic_vector(2 downto 0);
        valid : out std_logic
    );
end entity;

architecture rtl of prio_enc8 is
begin
    process (d)
    begin
        valid <= '1';
        if    d(7) = '1' then y <= "111";
        elsif d(6) = '1' then y <= "110";
        elsif d(5) = '1' then y <= "101";
        elsif d(4) = '1' then y <= "100";
        elsif d(3) = '1' then y <= "011";
        elsif d(2) = '1' then y <= "010";
        elsif d(1) = '1' then y <= "001";
        elsif d(0) = '1' then y <= "000";
        else
            y     <= "000";
            valid <= '0';
        end if;
    end process;
end architecture;
