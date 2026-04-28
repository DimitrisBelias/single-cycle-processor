library IEEE;
use IEEE.STD_LOGIC_1164.ALL;


use IEEE.NUMERIC_STD.ALL;



entity Registerr is
    Port ( CLK  : in  STD_LOGIC;
		   RST  : in  STD_LOGIC;
           WE   : in  STD_LOGIC;
           Data : in  STD_LOGIC_VECTOR (31 downto 0);
           Dout : out STD_LOGIC_VECTOR (31 downto 0));
end Registerr;

architecture Behavioral of Registerr is

SIGNAL temp : STD_LOGIC_VECTOR (31 DOWNTO 0) := (others => '0');  -- arxikopoio ola 0

begin

	PROCESS
	BEGIN
	
		 Wait until CLK'EVENT AND CLK = '1';
		 
		 IF RST = '1' THEN          
			temp <= (others => '0');
		 ELSE
			IF WE = '1' THEN
				temp <= Data;
			ELSE
				temp <= temp;
			END IF;
		 END IF;
		 
	END PROCESS;

	Dout <= temp;
	
end Behavioral;