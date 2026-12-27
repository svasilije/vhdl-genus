--00 to 99 counter made of two mod 10 counters
library ieee;
use ieee.std_logic_1164.all;

entity counter_bcd99 is
    port (
        clk, rst    : in  std_logic;
        en          : in  std_logic;
        ones, tens  : out std_logic_vector(3 downto 0)
    );
end entity;

architecture rtl of counter_bcd99 is
    signal tc, en_tens : std_logic;
begin
    u_ones : entity work.counter_mod port map (clk => clk, rst => rst, en => en, q => ones, tc => tc);

    --tens advances only when ones rolls over
    en_tens <= en and tc;

    u_tens : entity work.counter_mod port map (clk => clk, rst => rst, en => en_tens, q => tens, tc => open);
end architecture;
