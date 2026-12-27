--4 x 8 register file, one write port and two read ports
library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

entity reg_file is
    port (
        clk, we    : in  std_logic;
        wa, ra, rb : in  std_logic_vector(1 downto 0);
        wd         : in  std_logic_vector(7 downto 0);
        qa, qb     : out std_logic_vector(7 downto 0)
    );
end entity;

architecture rtl of reg_file is
    type regs_t is array (0 to 3) of std_logic_vector(7 downto 0);
    signal r : regs_t;
begin
    process (clk)
    begin
        if rising_edge(clk) then
            if we = '1' then
                r(to_integer(unsigned(wa))) <= wd;
            end if;
        end if;
    end process;

    qa <= r(to_integer(unsigned(ra)));
    qb <= r(to_integer(unsigned(rb)));
end architecture;
