--rising edge detector, one cycle pulse
library ieee;
use ieee.std_logic_1164.all;

entity edge_det is
    port (
        clk, rst, d : in  std_logic;
        pulse       : out std_logic
    );
end entity;

architecture rtl of edge_det is
    signal prev : std_logic;
begin
    process (clk, rst)
    begin
        if rst = '1' then
            prev <= '0';
        elsif rising_edge(clk) then
            prev <= d;
        end if;
    end process;

    pulse <= d and not prev;
end architecture;
