
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;



entity EXECSTAGE is
    Port ( RF_A  : in  STD_LOGIC_VECTOR (31 downto 0);
           RF_B  : in  STD_LOGIC_VECTOR (31 downto 0);
           Immed : in  STD_LOGIC_VECTOR (31 downto 0);
           ALU_Bin_sel : in  STD_LOGIC;
           ALU_func : in  STD_LOGIC_VECTOR (3 downto 0);
           ALU_out  : out  STD_LOGIC_VECTOR (31 downto 0);
		   Ovf  : out STD_LOGIC;
		   Zero : out STD_LOGIC;
		   Cout : out STD_LOGIC);
end EXECSTAGE;

architecture Structural of EXECSTAGE is

                      
	COMPONENT ALU
	PORT(
		A  : IN std_logic_vector(31 downto 0);
		B  : IN std_logic_vector(31 downto 0);
		Op : IN std_logic_vector(3 downto 0);          
		Output : OUT std_logic_vector(31 downto 0);
		Zero : OUT std_logic;
		Cout : OUT std_logic;
		Ovf  : OUT std_logic
		);
	END COMPONENT;

	COMPONENT MUX_2to1
	PORT(
		In0 : IN std_logic_vector(31 downto 0);
		In1 : IN std_logic_vector(31 downto 0);
		SEL : IN std_logic;          
		Output : OUT std_logic_vector(31 downto 0)
		);
	END COMPONENT;

 SIGNAL Mux_Out : STD_LOGIC_VECTOR(31 downto 0);
	
begin

                          
									
	Inst_ALU: ALU PORT MAP(
		A  => RF_A,
		B  => Mux_Out,
		Op => ALU_func,
		Output => ALU_out,
		Zero => Zero,
		Cout => Cout,
		Ovf  => Ovf
	);


	Inst_MUX_2to1: MUX_2to1 PORT MAP(
		In0 => RF_B,
		In1 => Immed,
		SEL => ALU_Bin_sel,
		Output => Mux_Out
	);

end Structural;
