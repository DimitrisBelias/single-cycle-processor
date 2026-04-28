
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;


entity MEMSTAGE is
    Port ( Mem_WrEn : in  STD_LOGIC;
		   CLK      : in STD_LOGIC;
		   ByteOp	  : in STD_LOGIC;
           ALU_MEM_Addr : in  STD_LOGIC_VECTOR (31 downto 0);
           MEM_DataIn   : in  STD_LOGIC_VECTOR (31 downto 0);
           MEM_DataOut  : out  STD_LOGIC_VECTOR (31 downto 0));
end MEMSTAGE;

architecture Structural of MEMSTAGE is
                     
	
COMPONENT MEM
    PORT (
        clka  : IN  STD_LOGIC;
        wea   : IN  STD_LOGIC_VECTOR(0 DOWNTO 0);
        addra : IN  STD_LOGIC_VECTOR(9 DOWNTO 0);
        dina  : IN  STD_LOGIC_VECTOR(31 DOWNTO 0);
        douta : OUT STD_LOGIC_VECTOR(31 DOWNTO 0)
    );
END COMPONENT;

signal DataIn, DataOut : std_logic_vector (31 downto 0);

begin
	
	DataIn <= (31 downto 8 => '0') & Mem_DataIn(7 downto 0) when ByteOp = '1' else Mem_DataIn;
	Mem_DataOut <= (31 downto 8 => '0') & DataOut(7 downto 0) when ByteOp = '1' else DataOut;
	
						-- Instantiations
Inst_MEM: MEM
    PORT MAP(
        clka   => CLK,
        wea(0) => Mem_WrEn,
        addra  => ALU_MEM_Addr(11 downto 2),
        dina   => DataIn,
        douta  => DataOut
    );

end Structural;