--testbench for counter_updown
library ieee;
use ieee.std_logic_1164.all;

entity tb_counter_updown is
end entity;

architecture sim of tb_counter_updown is
    signal clk : std_logic := '0';
    signal rst : std_logic := '0';
    signal load : std_logic := '0';
    signal en : std_logic := '0';
    signal up : std_logic := '0';
    signal d : std_logic_vector(3 downto 0) := (others => '0');
    signal q : std_logic_vector(3 downto 0);
begin
    dut : entity work.counter_updown port map (clk => clk, rst => rst, load => load, en => en, up => up, d => d, q => q);

    clk <= not clk after 5 ns;

    process
    begin
        rst <= '1'; wait for 10 ns;
        rst <= '0'; load <= '1'; d <= "1000"; wait for 10 ns;
        load <= '0'; en <= '1'; up <= '1'; wait for 30 ns;
        up <= '0'; wait for 50 ns;
        wait;
    end process;
end architecture;
