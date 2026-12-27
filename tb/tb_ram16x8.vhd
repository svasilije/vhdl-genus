--testbench for ram16x8
library ieee;
use ieee.std_logic_1164.all;

entity tb_ram16x8 is
end entity;

architecture sim of tb_ram16x8 is
    signal clk : std_logic := '0';
    signal we : std_logic := '0';
    signal addr : std_logic_vector(3 downto 0) := (others => '0');
    signal din : std_logic_vector(7 downto 0) := (others => '0');
    signal dout : std_logic_vector(7 downto 0);
begin
    dut : entity work.ram16x8 port map (clk => clk, we => we, addr => addr, din => din, dout => dout);

    clk <= not clk after 5 ns;

    process
    begin
        we <= '1'; addr <= "0011"; din <= "01011010"; wait for 10 ns;
        addr <= "0111"; din <= "11000011"; wait for 10 ns;
        we <= '0'; addr <= "0011"; wait for 10 ns;
        addr <= "0111"; wait for 10 ns;
        wait;
    end process;
end architecture;
