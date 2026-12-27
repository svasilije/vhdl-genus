--8 bit comparator made of two 4 bit comparators
library ieee;
use ieee.std_logic_1164.all;

entity comp8 is
    port (
        a, b : in  std_logic_vector(7 downto 0);
        gt, eq, lt : out std_logic
    );
end entity;

architecture rtl of comp8 is
    signal gt_h, eq_h, lt_h, gt_l, eq_l, lt_l : std_logic;
begin
    hi : entity work.comp4 port map (a => a(7 downto 4), b => b(7 downto 4), gt => gt_h, eq => eq_h, lt => lt_h);
    lo : entity work.comp4 port map (a => a(3 downto 0), b => b(3 downto 0), gt => gt_l, eq => eq_l, lt => lt_l);

    --the low half only matters when the high halves are equal
    gt <= gt_h or (eq_h and gt_l);
    eq <= eq_h and eq_l;
    lt <= lt_h or (eq_h and lt_l);
end architecture;
