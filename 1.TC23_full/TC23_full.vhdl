library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity TC23_full is
    Port (X, Q1, Q0 : in std_logic;
        FULL : out std_logic
    );
end TC23_full;

architecture Behavioral of TC23_full is
begin
    FULL <= X AND Q1 AND Q0 ;
end Behavioral;
