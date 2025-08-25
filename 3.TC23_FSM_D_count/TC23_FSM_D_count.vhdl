library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity TC23_FSM_D is
    Port (
        CLK : in std_logic;  
        RST : in std_logic;    
        X : in std_logic;    
        z : out std_logic  
    );
end TC23_FSM_D;

architecture Behavioral of TC23_FSM_D is
 type estados :(S1, S0);
    signal estado_actual, siguiente_estado : estados;
   

begin
    process (CLK, RST)
    begin
        if RST = '1' then
            estado_actual <= S0;
        elsif rising_edge(CLK) then
            estado_actual <= siguiente_estado;
        end if;
    end process;

    process (estado_actual, X)
    begin
        case estado_actual is
            when S0 =>
                if X = '1' then
                    siguiente_estado <= S1;
                else
                    siguiente_estado <= S0;
                end if;
            when S1 =>
                if X = '0' then
                    siguiente_estado <= S0;
                else
                    siguiente_estado <= S1;
                end if;
            when others =>
                siguiente_estado <= S0;  
        end case;
    end process;

S0 <= estado_actual;

end Behavioral;
