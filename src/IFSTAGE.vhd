library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;

entity IFSTAGE is
    Port ( PC_Immed : in  STD_LOGIC_VECTOR (31 downto 0);
           PC_sel   : in  STD_LOGIC;
           PC_LdEn  : in  STD_LOGIC;
           Reset    : in  STD_LOGIC;
           Clk      : in  STD_LOGIC;
           Instr    : out STD_LOGIC_VECTOR (31 downto 0));
end IFSTAGE;

architecture Structural of IFSTAGE is

    COMPONENT dist_mem_gen_0
        PORT (
            a : IN  STD_LOGIC_VECTOR(9 DOWNTO 0);
            spo : OUT STD_LOGIC_VECTOR(31 DOWNTO 0)
        );
    END COMPONENT;
    
    COMPONENT PC
        PORT(
            CLK     : IN  STD_LOGIC;
            RST     : IN  STD_LOGIC;
            PC_LdEn : IN  STD_LOGIC;
            Din     : IN  STD_LOGIC_VECTOR(31 downto 0);          
            Dout    : OUT STD_LOGIC_VECTOR(31 downto 0)
        );
    END COMPONENT;
		
    COMPONENT MUX_2to1
        PORT(
            In0    : IN  STD_LOGIC_VECTOR(31 downto 0);
            In1    : IN  STD_LOGIC_VECTOR(31 downto 0);
            SEL    : IN  STD_LOGIC;          
            Output : OUT STD_LOGIC_VECTOR(31 downto 0)
        );
    END COMPONENT;

    COMPONENT Adder4
        PORT(
            Add4_in  : IN  STD_LOGIC_VECTOR(31 downto 0);          
            Add4_out : OUT STD_LOGIC_VECTOR(31 downto 0)
        );
    END COMPONENT;

    COMPONENT Adder_4_Im
        PORT(
            PC_Immed   : IN  STD_LOGIC_VECTOR(31 downto 0);
            Add4Im_in  : IN  STD_LOGIC_VECTOR(31 downto 0);          
            Add4Im_out : OUT STD_LOGIC_VECTOR(31 downto 0)
        );
    END COMPONENT;

    SIGNAL Mux_out, PC_out, Add4_Dout, Add4Im_Dout : STD_LOGIC_VECTOR(31 DOWNTO 0);

begin


    Inst_IMEM: dist_mem_gen_0 PORT MAP (
        a => PC_out(11 downto 2),
        spo => Instr
    );

    Inst_PC: PC PORT MAP(
        CLK     => Clk,
        RST     => Reset,
        PC_LdEn => PC_LdEn,
        Din     => Mux_out,
        Dout    => PC_out
    );
		
    Inst_MUX_2to1: MUX_2to1 PORT MAP(
        In0    => Add4_Dout,
        In1    => Add4Im_Dout,
        SEL    => PC_sel,
        Output => Mux_out
    );
		
    Inst_Adder4: Adder4 PORT MAP(
        Add4_in  => PC_out,
        Add4_out => Add4_Dout
    );

    Inst_Adder_4_Im: Adder_4_Im PORT MAP(
        PC_Immed   => PC_Immed,
        Add4Im_in  => Add4_Dout,
        Add4Im_out => Add4Im_Dout
    );

end Structural;