library ieee;
use ieee.std_logic_1164.all;

entity counter16 is
    port (
        clk, rst : in  std_logic;
        en       : in  std_logic;
        q        : out std_logic_vector(15 downto 0)
    );
end entity;

architecture rtl of counter16 is
    signal q0, q1, q2, q3 : std_logic_vector(3 downto 0);
    signal en1, en2, en3  : std_logic;
begin
    en1 <= '1' when en = '1'  and q0 = "1111" else '0';
    en2 <= '1' when en1 = '1' and q1 = "1111" else '0';
    en3 <= '1' when en2 = '1' and q2 = "1111" else '0';

    u0 : entity work.counter_up port map (clk => clk, rst => rst, en => en,  q => q0);
    u1 : entity work.counter_up port map (clk => clk, rst => rst, en => en1, q => q1);
    u2 : entity work.counter_up port map (clk => clk, rst => rst, en => en2, q => q2);
    u3 : entity work.counter_up port map (clk => clk, rst => rst, en => en3, q => q3);

    q <= q3 & q2 & q1 & q0;
end architecture;