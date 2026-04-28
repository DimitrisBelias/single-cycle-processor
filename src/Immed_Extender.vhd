
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;



entity Immed_Extender is
    Port ( Immed : in  STD_LOGIC_VECTOR (15 downto 0);
		   Opcode: in STD_LOGIC_VECTOR (5 downto 0);
           Output : out  STD_LOGIC_VECTOR (31 downto 0));
end Immed_Extender;

architecture Behavioral of Immed_Extender is

begin
	
	Output <= (31 downto 16 => Immed(15)) & Immed when 					-- Sign Extend  li, addi, lb, sb, lw, sw
					  Opcode = "111000" or Opcode = "110000" or Opcode = "000011" 
				   or Opcode = "000111" or Opcode = "001111" or Opcode = "011111"  
					
			  else (31 downto 16 => '0') & Immed when 			   		-- Zero Fill  andi, ori
					Opcode = "110010" or Opcode = "110011"
					
			  else (31 downto 18 => Immed(15)) & Immed & "00" when   	-- Sign Extend << 2  B, beq, bne
					Opcode = "111111" or Opcode = "010000" or Opcode = "010001"
					
			  else Immed & (15 downto 0 => '0') when                    -- Immed << 16 (zero fill)  lui
					Opcode = "111001";
	
end Behavioral;
