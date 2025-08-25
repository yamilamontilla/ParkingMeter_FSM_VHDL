library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity TC23_transicion_D is
    Port (CLK, Q1, Q0, X: in std_logic;
         D1, D0 : out std_logic
    );
end TC23_transicion_D;

architecture Behavioral of TC23_transicion_D is
begin
process (CLK) begin    
        if rising_edge(CLK) then
            D1 <= (X AND NOT Q1 AND Q0) OR (NOT X AND Q1) OR (Q1 AND NOT Q0);
            D0 <= (X AND NOT Q0) OR (NOT X AND Q0);
       
        end if;
    end process;
end Behavioral;
