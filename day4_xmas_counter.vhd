library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

entity day4_xmas_counter is
    generic (
        ROWS : integer := 10;
        COLS : integer := 10
    );
    port (
        clk        : in  std_logic;
        reset_n    : in  std_logic;
        start      : in  std_logic;
        done       : out std_logic;
        total_hits : out unsigned(7 downto 0)
    );
end entity;

architecture rtl of day4_xmas_counter is

    type grid_t is array (0 to ROWS-1, 0 to COLS-1) of character;

    signal grid : grid_t := (
        0 => ('M','M','M','S','X','X','M','A','S','M'),
        1 => ('M','S','A','M','X','M','S','M','S','A'),
        2 => ('A','M','X','S','X','M','A','A','M','M'),
        3 => ('M','S','A','M','A','S','M','S','M','X'),
        4 => ('X','M','A','S','A','M','X','A','M','M'),
        5 => ('X','X','A','M','M','X','X','A','M','A'),
        6 => ('S','M','S','M','S','A','S','X','S','S'),
        7 => ('S','A','X','A','M','A','S','A','A','A'),
        8 => ('M','A','M','M','M','X','M','M','M','M'),
        9 => ('M','X','M','X','A','X','M','A','S','X')
    );

    type dir_rec_t is record
        dx : integer;
        dy : integer;
    end record;

    type direction_t is array (0 to 7) of dir_rec_t;

    constant directions : direction_t := (
        (dx => 0,  dy => 1),
        (dx => 1,  dy => 0),
        (dx => 0,  dy => -1),
        (dx => -1, dy => 0),
        (dx => 1,  dy => 1),
        (dx => -1, dy => -1),
        (dx => 1,  dy => -1),
        (dx => -1, dy => 1)
    );

    signal row     : integer range 0 to ROWS-1 := 0;
    signal col     : integer range 0 to COLS-1 := 0;
    signal dir     : integer range 0 to 7 := 0;
    signal count   : unsigned(7 downto 0) := (others => '0');
    signal running : std_logic := '0';

function check_match(
    g  : grid_t;
    r  : integer;
    c  : integer;
    dx : integer;
    dy : integer
) return boolean is
    variable r1, r2, r3 : integer;
    variable c1, c2, c3 : integer;
begin
    r1 := r + dx;
    r2 := r + 2*dx;
    r3 := r + 3*dx;
    c1 := c + dy;
    c2 := c + 2*dy;
    c3 := c + 3*dy;

    if r3 < 0 or r3 >= ROWS or c3 < 0 or c3 >= COLS then
        return false;
    end if;

    if g(r1,c1) = 'M' and
       g(r2,c2) = 'A' and
       g(r3,c3) = 'S' then
        return true;
    else
        return false;
    end if;
end function;


begin

    process(clk, reset_n)
    begin
        if reset_n = '0' then
            row     <= 0;
            col     <= 0;
            dir     <= 0;
            count   <= (others => '0');
            running <= '0';
            done    <= '0';
        elsif rising_edge(clk) then
            if start = '1' then
                row     <= 0;
                col     <= 0;
                dir     <= 0;
                count   <= (others => '0');
                running <= '1';
                done    <= '0';
            elsif running = '1' then
                if grid(row,col) = 'X' then
                    if check_match(grid, row, col, directions(dir).dx, directions(dir).dy) then
                        count <= count + 1;
                    end if;
                end if;

                if dir < 7 then
                    dir <= dir + 1;
                else
                    dir <= 0;
                    if col < COLS-1 then
                        col <= col + 1;
                    else
                        col <= 0;
                        if row < ROWS-1 then
                            row <= row + 1;
                        else
                            running <= '0';
                            done    <= '1';
                        end if;
                    end if;
                end if;
            end if;
        end if;
    end process;

    total_hits <= count;

end architecture;
