--testbench for reg_file
library ieee;
use ieee.std_logic_1164.all;

entity tb_reg_file is
end entity;

architecture sim of tb_reg_file is
    signal clk : std_logic := '0';
    signal we : std_logic := '0';
    signal wa : std_logic_vector(1 downto 0) := (others => '0');
    signal ra : std_logic_vector(1 downto 0) := (others => '0');
    signal rb : std_logic_vector(1 downto 0) := (others => '0');
    signal wd : std_logic_vector(7 downto 0) := (others => '0');
    signal qa : std_logic_vector(7 downto 0);
    signal qb : std_logic_vector(7 downto 0);
begin
    dut : entity work.reg_file port map (clk => clk, we => we, wa => wa, ra => ra, rb => rb, wd => wd, qa => qa, qb => qb);

    clk <= not clk after 5 ns;

    process
    begin
        we <= '1'; wa <= "01"; wd <= "00010001"; wait for 10 ns;
        wa <= "10"; wd <= "00100010"; wait for 10 ns;
        we <= '0'; ra <= "01"; rb <= "10"; wait for 10 ns;
        wait;
    end process;
end architecture;
