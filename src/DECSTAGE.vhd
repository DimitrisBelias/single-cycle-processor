
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;



entity DECSTAGE is
    Port ( Instr   : in  STD_LOGIC_VECTOR (31 downto 0);
           RF_WrEn : in  STD_LOGIC;
           ALU_out : in  STD_LOGIC_VECTOR (31 downto 0);
           MEM_out : in  STD_LOGIC_VECTOR (31 downto 0);
           RF_WrData_sel : in  STD_LOGIC;
           RF_B_sel : in  STD_LOGIC;
           Clk      : in  STD_LOGIC;
           Reset    : in  STD_LOGIC;
           Immed : out  STD_LOGIC_VECTOR (31 downto 0);
           RF_A  : out  STD_LOGIC_VECTOR (31 downto 0);
           RF_B  : out  STD_LOGIC_VECTOR (31 downto 0));
end DECSTAGE;

architecture Structural of DECSTAGE is

                 
							 
	COMPONENT RegisterFile
		PORT(
			CLK  : IN std_logic;
			RST  : IN std_logic;
			WrEn : IN std_logic;
			Ard1 : IN std_logic_vector(4 downto 0);
			Ard2 : IN std_logic_vector(4 downto 0);
			Awr  : IN std_logic_vector(4 downto 0);
			Din  : IN std_logic_vector(31 downto 0);          
			Dout1 : OUT std_logic_vector(31 downto 0);
			Dout2 : OUT std_logic_vector(31 downto 0)
			);
	END COMPONENT;
	
	COMPONENT MUX_2to1
		PORT(
			In0    : IN std_logic_vector(31 downto 0);
			In1    : IN std_logic_vector(31 downto 0);
			SEL    : IN std_logic;          
			Output : OUT std_logic_vector(31 downto 0)
			);
	END COMPONENT;
	
	COMPONENT MUX_2to1_5Bit       
	PORT(
		In0    : IN std_logic_vector(4 downto 0);
		In1    : IN std_logic_vector(4 downto 0);
		SEL    : IN std_logic;          
		Output : OUT std_logic_vector(4 downto 0)
		);
	END COMPONENT;
	
	COMPONENT Immed_Extender
		PORT(
			Immed  : IN std_logic_vector(15 downto 0);
			Opcode : IN std_logic_vector(5 downto 0);          
			Output : OUT std_logic_vector(31 downto 0)
			);
	END COMPONENT;


SIGNAL Mux_out1 : STD_LOGIC_VECTOR(4 downto 0);
signal Mux_out2 : STD_LOGIC_VECTOR(31 downto 0);

	
begin
	
	
	Inst_RegisterFile: RegisterFile PORT MAP(
		CLK => Clk,
		RST => Reset,
		WrEn => RF_WrEn,
		Ard1 => Instr(25 downto 21),
		Ard2 => Mux_out1,
		Awr  => Instr(20 downto 16),
		Din  => Mux_out2,
		Dout1 => RF_A,
		Dout2 => RF_B
	);
	
  Inst_MUX_2to1_5Bit: MUX_2to1_5Bit PORT MAP(   
		In0 => Instr(15 downto 11),
		In1 => Instr(20 downto 16),
		SEL => RF_B_sel,
		Output => Mux_out1
	);
	
  Inst_MUX_2to1: MUX_2to1 PORT MAP(   
		In0 => ALU_OUT,
		In1 => MEM_OUT,                
		SEL => RF_WrData_sel,
		Output => Mux_out2
	);

	Inst_Immed_Extender: Immed_Extender PORT MAP(  
		Immed  => Instr(15 downto 0),
		Opcode => Instr(31 downto 26),
		Output => Immed
	);
	

end Structural;
