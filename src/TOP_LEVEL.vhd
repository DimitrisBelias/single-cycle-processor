
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;


entity TOP_LEVEL is
	 Port ( CLK : in  STD_LOGIC;
			  RESET : in  STD_LOGIC;
			  Ovf : out  STD_LOGIC;
			  Cout : out  STD_LOGIC);
end TOP_LEVEL;

architecture Behavioral of TOP_LEVEL is

	COMPONENT CONTROL
		PORT(
			CLK : IN std_logic;
			RESET : IN std_logic;
			Instr : IN std_logic_vector(31 downto 0);
			Zero : IN std_logic;
			Ovf : IN std_logic;
			Cout : IN std_logic;
			ALU_func : OUT STD_LOGIC_VECTOR(3 downto 0);
			ALU_Bin_sel : OUT std_logic;
			RF_WrData_sel : OUT std_logic;
			RF_B_sel : OUT std_logic;
			RF_WrEn : OUT std_logic;
			PC_Sel : OUT std_logic;
			PC_LdEn : OUT std_logic;
			Mem_WrEn : OUT std_logic;
			ByteOp	  : out STD_LOGIC
			);
		END COMPONENT;

	COMPONENT DATAPATH
		PORT(
			CLK : IN std_logic;
			RESET : IN std_logic;
			ALU_Bin_sel : IN std_logic;
			RF_WrData_sel : IN std_logic;
			RF_B_sel : IN std_logic;
			RF_WrEn : IN std_logic;
			PC_Sel : IN std_logic;
			PC_LdEn : IN std_logic;
			Mem_WrEn : IN std_logic;
			ByteOp	  : in STD_LOGIC;
			ALU_func : IN STD_LOGIC_VECTOR(3 downto 0);
			Instr : OUT std_logic_vector(31 downto 0);
			Zero : OUT std_logic;
			Ovf : OUT std_logic;
			Cout : OUT std_logic
			);
		END COMPONENT;

	SIGNAL Zero, Cout_temp, Ovf_temp, ALU_Bin_sel, RF_WrData_sel : STD_LOGIC;
	SIGNAL RF_B_sel, RF_WrEn, PC_Sel, PC_LdEn, Mem_WrEn, ByteOp : STD_LOGIC;
	SIGNAL ALU_func : STD_LOGIC_VECTOR(3 downto 0);
	SIGNAL Instr : STD_LOGIC_VECTOR(31 downto 0);

	begin
	

	Inst_CONTROL: CONTROL PORT MAP(
			CLK => CLK,
			RESET => RESET,
			Instr => Instr,
			Zero => Zero,
			Ovf => Ovf_temp,
			Cout => Cout_temp,

			ALU_func => ALU_func,
			ALU_Bin_sel => ALU_Bin_sel,
			RF_WrData_sel => RF_WrData_sel,
			RF_B_sel => RF_B_sel,
			RF_WrEn => RF_WrEn,
			PC_Sel => PC_Sel,
			PC_LdEn => PC_LdEn,
			Mem_WrEn => Mem_WrEn,
			ByteOp => ByteOp
		);

	Inst_DATAPATH: DATAPATH PORT MAP(
			CLK => CLK,
			RESET => RESET,
			ALU_Bin_sel => ALU_Bin_sel,
			RF_WrData_sel => RF_WrData_sel,
			RF_B_sel => RF_B_sel,
			RF_WrEn => RF_WrEn,
			PC_Sel => PC_Sel,
			PC_LdEn => PC_LdEn,
			Mem_WrEn => Mem_WrEn,
			ByteOp => ByteOp,      ----
			ALU_func => ALU_func,
			Instr => Instr,
			Zero => Zero,
			--Ovf => Ovf_temp,
			--Cout => Cout_temp
			Ovf  => Ovf,  
            Cout => Cout
		);

	end Behavioral;
