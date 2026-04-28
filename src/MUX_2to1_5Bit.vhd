library IEEE;
use IEEE.STD_LOGIC_1164.ALL;


entity MUX_2to1_5Bit is
    Port ( In0 : in  STD_LOGIC_VECTOR (4 downto 0);
           In1 : in  STD_LOGIC_VECTOR (4 downto 0);
           SEL : in  STD_LOGIC;
           Output : out  STD_LOGIC_VECTOR (4 downto 0));
end MUX_2to1_5Bit;

architecture Behavioral of MUX_2to1_5Bit is

begin

	Output <= In0 when SEL = '0' else In1;    
end Behavioral;

