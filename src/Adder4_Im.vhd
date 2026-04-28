
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.STD_LOGIC_ARITH.ALL;
use IEEE.STD_LOGIC_UNSIGNED.ALL;


entity Adder_4_Im is
    Port ( PC_Immed   : in  STD_LOGIC_VECTOR (31 downto 0);
           Add4Im_in  : in  STD_LOGIC_VECTOR (31 downto 0);
           Add4Im_out : out  STD_LOGIC_VECTOR (31 downto 0));
end Adder_4_Im;

architecture Behavioral of Adder_4_Im is

SIGNAL temp: STD_LOGIC_VECTOR(31 DOWNTO 0) := (others => '0');

begin

	temp <= (Add4Im_in + PC_Immed);   -- PC + 4 + immediate

	Add4Im_out <= temp;

end Behavioral;
 