library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity TC23_testbench is
end TC23_testbench;

architecture Behavioral of TC23_testbench is
    signal CLK, RST, FULL, ticket_out : std_logic;
    signal Q1, Q0 : std_logic;

    component TC23_FSM_D_count
        Port ( CLK, RST : in std_logic;
               FULL : out std_logic;
               Q1, Q0 : out std_logic );
    end component;

    component TC23_FSM_D
        Port ( CLK, RST, FULL : in std_logic;
               ticket_out : out std_logic );
    end component;

begin

    Counter: TC23_FSM_D_count
        Port map (
            CLK => CLK,
            RST => RST,
            FULL => FULL,
            Q1 => Q1,
            Q0 => Q0
        );

 DUT : TC23_FSM_D
        Port map (
            CLK => CLK,
            RST => RST,
            FULL => FULL,
            ticket_out => ticket_out
        );

    process
    begin
        CLK <= '0'; RST <= '1';
        wait for 20 ns; RST <= '0';
        wait for 400 ns;
        wait;
    end process;

  
    process
    begin
        while true loop
            CLK <= not CLK;
            wait for 10 ns;
        end loop;
    end process;

end Behavioral;
