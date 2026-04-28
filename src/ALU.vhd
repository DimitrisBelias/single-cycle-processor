library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.STD_LOGIC_ARITH.ALL;
use IEEE.STD_LOGIC_UNSIGNED.ALL;



entity ALU is
    Port ( A  : in  STD_LOGIC_VECTOR (31 downto 0);
           B  : in  STD_LOGIC_VECTOR (31 downto 0);
           Op : in  STD_LOGIC_VECTOR (3 downto 0);
           Output : out  STD_LOGIC_VECTOR (31 downto 0);
           Zero : out  STD_LOGIC;
           Cout : out  STD_LOGIC;
           Ovf  : out  STD_LOGIC);
end ALU;

architecture Structural of ALU is   

SIGNAL Result : STD_LOGIC_VECTOR (32 DOWNTO 0);   
SIGNAL A_33, B_33, B_33_Compl : STD_LOGIC_VECTOR (32 DOWNTO 0);  


begin

	A_33 <= ('0' & A);     
	B_33 <= ('0' & B); 
	B_33_Compl <= ((not B_33) + 1);  
	
	Result <= 	(A_33 + B_33) 			when Op = "0000" else    
					(A_33 + B_33_Compl)  when Op = "0001" else    
					(A_33 and B_33) 		when Op = "0010" else     
					(A_33 or B_33)  		when Op = "0011" else    
					(not A_33)      		when Op = "0100" else     
					('0' & A_33 (31) & A_33 (31 downto 1)) when Op = "1000" else   
					("00" & A_33 (31 downto 1))       		when Op = "1001" else   
					('0' & A_33 (30 downto 0) & '0')       when Op = "1010" else      
					('0' & A_33 (30 downto 0) & A_33 (31)) 	when Op = "1100" else    
					('0' & A_33 (0) & A_33 (31 downto 1))  when Op = "1101" else    
					(others => '0');                             						   

	Output <= Result(31 downto 0);
	
	Zero   <= '1' when Result(31 downto 0) = x"00000000" else '0';
	
	
    Ovf <= '1' when (Op = "0000" and (A(31) = B(31)) and (Result(31) /= A(31))) else
           '1' when (Op = "0001" and (A(31) /= B(31)) and (Result(31) /= A(31))) else
           '0';
    
    --
    Cout <= Result(32) when (Op = "0000" or Op = "0001") else '0';
        

end Structural;

