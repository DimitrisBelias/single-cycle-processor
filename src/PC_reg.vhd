library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity PC is
    Port ( CLK     : in  STD_LOGIC;
           RST     : in  STD_LOGIC;
           PC_LdEn : in  STD_LOGIC;
           Din     : in  STD_LOGIC_VECTOR (31 downto 0);
           Dout    : out  STD_LOGIC_VECTOR (31 downto 0));
end PC;

architecture Behavioral of PC is   -- San to Regist, idia ulopoihsh

SIGNAL temp : STD_LOGIC_VECTOR (31 DOWNTO 0) := (others => '0');

begin

	PROCESS
	BEGIN
	
		 Wait until CLK'EVENT AND CLK = '1';
		 
		 IF RST = '1' THEN          
			temp <= (others => '0');
		 ELSE
			IF PC_LdEn = '1' THEN
				temp <= Din;
			ELSE
				temp <= temp;
			END IF;
		 END IF;
		 
	END PROCESS;

	Dout <= temp;
	
end Behavioral;
