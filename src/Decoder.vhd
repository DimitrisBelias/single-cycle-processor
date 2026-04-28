library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

use IEEE.NUMERIC_STD.ALL;


entity Decoder is
    Port ( Input  : in   STD_LOGIC_VECTOR (4 downto 0);
           Output : out  STD_LOGIC_VECTOR (31 downto 0));
end Decoder;

architecture Structural of Decoder is

begin
	
	Output <= std_logic_vector( shift_left( to_unsigned(1, 32), to_integer(unsigned(Input) ) ) );  

end Structural;
