--sipo shift register made of d flip flops
library ieee;
use ieee.std_logic_1164.all;

entity shift_sipo_ff is
    port (
        clk, rst, din : in  std_logic;
        q             : out std_logic_vector(3 downto 0)
    );
end entity;

architecture rtl of shift_sipo_ff is
    signal s : std_logic_vector(3 downto 0);
begin
    ff0 : entity work.d_ff port map (clk => clk, rst => rst, d => din, q => s(0));
    ff1 : entity work.d_ff port map (clk => clk, rst => rst, d => s(0), q => s(1));
    ff2 : entity work.d_ff port map (clk => clk, rst => rst, d => s(1), q => s(2));
    ff3 : entity work.d_ff port map (clk => clk, rst => rst, d => s(2), q => s(3));

    q <= s;
end architecture;
