
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity DATAPATH is
    Port (  CLK   : in  STD_LOGIC;
            RESET : in  STD_LOGIC;         
				ALU_Bin_sel : IN std_logic;
				RF_WrData_sel : IN std_logic;
				RF_B_sel : IN std_logic;
				RF_WrEn : IN std_logic;
				PC_Sel  : IN std_logic;
				PC_LdEn : IN std_logic;
				Mem_WrEn : IN std_logic;
				ByteOp	  : in STD_LOGIC;  ----
				ALU_func : IN STD_LOGIC_VECTOR(3 downto 0);
				Instr : OUT std_logic_vector(31 downto 0);
				Zero  : OUT std_logic;
				Ovf  : OUT std_logic;
				Cout : OUT std_logic );
end DATAPATH;

architecture Structural of DATAPATH is

                     
							 
	COMPONENT IFSTAGE
		PORT(
			PC_Immed : IN std_logic_vector(31 downto 0);
			PC_sel   : IN std_logic;
			PC_LdEn  : IN std_logic;
			Reset    : IN std_logic;
			Clk      : IN std_logic;          
			Instr    : OUT std_logic_vector(31 downto 0)
			);
	END COMPONENT;
	
	COMPONENT DECSTAGE
		PORT(
			Instr   : IN std_logic_vector(31 downto 0);
			RF_WrEn : IN std_logic;
			ALU_out : IN std_logic_vector(31 downto 0);
			MEM_out : IN std_logic_vector(31 downto 0);
			RF_WrData_sel : IN std_logic;
			RF_B_sel : IN std_logic;
			Clk      : IN std_logic;
			Reset    : IN std_logic;          
			Immed : OUT std_logic_vector(31 downto 0);
			RF_A  : OUT std_logic_vector(31 downto 0);
			RF_B  : OUT std_logic_vector(31 downto 0)
			);
	END COMPONENT;
	
	COMPONENT EXECSTAGE
		PORT(
			RF_A  : IN std_logic_vector(31 downto 0);
			RF_B  : IN std_logic_vector(31 downto 0);
			Immed : IN std_logic_vector(31 downto 0);
			ALU_Bin_sel : IN std_logic;
			ALU_func : IN std_logic_vector(3 downto 0);          
			ALU_out  : OUT std_logic_vector(31 downto 0);
			Ovf  : OUT std_logic;
			Zero : OUT std_logic;
			Cout : OUT std_logic
			);
	END COMPONENT;

	COMPONENT MEMSTAGE
		PORT(
			Mem_WrEn : IN std_logic;
			CLK      : IN std_logic;
			ByteOp	  : in STD_LOGIC;
			ALU_MEM_Addr : IN std_logic_vector(31 downto 0);
			MEM_DataIn   : IN std_logic_vector(31 downto 0);          
			MEM_DataOut  : OUT std_logic_vector(31 downto 0)
			);
	END COMPONENT;

SIGNAL Instr_temp, ALU_out, MEM_DataOut, RF_A, RF_B : STD_LOGIC_VECTOR(31 downto 0);
SIGNAL Immed : STD_LOGIC_VECTOR(31 downto 0) := (others => '0');
begin

                                    
	Inst_IFSTAGE: IFSTAGE PORT MAP(
		PC_Immed => Immed,
		PC_sel   => PC_sel,
		PC_LdEn  => PC_LdEn,
		Reset => RESET,
		Clk   => CLK,
		Instr => Instr_temp
	);
	
	Inst_DECSTAGE: DECSTAGE PORT MAP(
		Instr   => Instr_temp,
		RF_WrEn => RF_WrEn,
		ALU_out => ALU_out,
		MEM_out => MEM_DataOut,
		RF_WrData_sel => RF_WrData_sel,
		RF_B_sel => RF_B_sel,
		Clk   => CLK,
		Reset => RESET,
		Immed => Immed,
		RF_A  => RF_A,
		RF_B  => RF_B
	); 	
	
	Inst_EXECSTAGE: EXECSTAGE PORT MAP(
		RF_A  => RF_A,
		RF_B  => RF_B,
		Immed => Immed,
		ALU_Bin_sel => ALU_Bin_sel,
		ALU_func    => ALU_func,
		ALU_out     => ALU_out,
		Ovf  => Ovf,
		Zero => Zero,
		Cout => Cout
	);
	
	Inst_MEMSTAGE: MEMSTAGE PORT MAP(
		Mem_WrEn => Mem_WrEn,
		CLK => CLK,
		ByteOp => ByteOp,
		ALU_MEM_Addr => ALU_out,
		MEM_DataIn   => RF_B,
		MEM_DataOut  => MEM_DataOut
	);
	
	Instr <= Instr_temp;
	
end Structural;
