library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity TC23_ffJK is
    Port ( CLK, J, K : in std_logic;  
        Q : out std_logic  
    );
end TC23_ffJK;

architecture Behavioral of TC23_ffJK is
   signal aux : std_logic;
begin
    process (CLK) begin
        if rising_edge (CLK) then  
             if ( J = '0' and K = '0') then
             aux <= aux; 
             elsif ( J = '0' and K = '1') then
             aux <= '0';     
             elsif ( J = '1' and K = '0') then
             aux <= '1';   
             else
             aux <= (not aux);
             end if;  
        end if;
    end process;
    Q <= aux;
end Behavioral;
