library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

entity tb_day4_xmas_counter is
end entity;

architecture sim of tb_day4_xmas_counter is

    signal clk        : std_logic := '0';
    signal reset_n    : std_logic := '0';
    signal start      : std_logic := '0';
    signal done       : std_logic;
    signal total_hits : unsigned(7 downto 0);

begin

    clk <= not clk after 5 ns;

    dut: entity work.day4_xmas_counter
        generic map (
            ROWS => 10,
            COLS => 10
        )
        port map (
            clk        => clk,
            reset_n    => reset_n,
            start      => start,
            done       => done,
            total_hits => total_hits
        );

    process
    begin
        reset_n <= '0';
        wait for 20 ns;
        reset_n <= '1';
        wait for 20 ns;

        start <= '1';
        wait for 10 ns;
        start <= '0';

        wait until done = '1';
        wait for 20 ns;

        report "XMAS count = " & integer'image(to_integer(total_hits));

        wait;
    end process;

end architecture;
