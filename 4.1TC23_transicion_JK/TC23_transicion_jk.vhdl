library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity TC23_transicion_JK is
    Port (CLK, Q1, Q0, D1, D0, X: in std_logic;
         J1, J0, K1, K0 : out std_logic
    );
end TC23_transicion_JK;

architecture Behavioral of TC23_transicion_JK is
begin
process (CLK) begin    
        if rising_edge(CLK) then
            J1 <= D1;
            J0 <= D0;
            K1 <= (not D1);
            K0 <= (not D0);
       
        end if;
    end process;
end Behavioral;
