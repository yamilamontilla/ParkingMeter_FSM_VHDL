library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity TC23_FSM_JK_count is
    Port ( CLK, X  : in std_logic;
        FULL, Q1, Q0 : out std_logic
    );
end TC23_FSM_JK_count;

architecture Behavioral of TC23_FSM_JK_count is
    signal J1, J0, K1, K0 : std_logic;
    signal Q1_interno, Q0_interno : std_logic;

    component TC23_ffJK
        Port ( CLK, J, K : in std_logic;
               Q : out std_logic
        );
    end component;

    component TC23_transicion_JK
        Port ( CLK, Q1, Q0, D1, D0, X : in std_logic;
               J1, J0, K1, K0 : out std_logic
        );
    end component;

    component TC23_full
        Port ( X, Q1, Q0 : in std_logic;
               FULL : out std_logic
        );
    end component;

begin

DUT : TC23_transicion_JK
        Port Map (
            CLK => CLK,
            Q1 => Q1_interno,
            Q0 => Q0_interno,
            D1 => Q1_interno,
            D0 => Q0_interno,
            X => X,
            J1 => J1,
            J0 => J0,
            K1 => K1,
            K0 => K0
        );

ffJK1: TC23_ffJK
        Port Map (
            CLK => CLK,
            J => J1,
            K => K1,
            Q => Q1_interno
        );

ffJK0 : TC23_ffJK
        Port Map (
            CLK => CLK,
            J => J0,
            K => K0,
            Q => Q0_interno
        );

    full_inst : TC23_full
        Port Map (
            X => X,
            Q1 => Q1_interno,
            Q0 => Q0_interno,
            FULL => FULL
        );

    Q1 <= Q1_interno;
    Q0 <= Q0_interno;

end Behavioral;
