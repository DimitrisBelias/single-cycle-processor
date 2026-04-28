library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity RegisterFile is
    Port ( CLK   : in  STD_LOGIC;
           RST   : in  STD_LOGIC;
           WrEn  : in  STD_LOGIC;
           Ard1  : in  STD_LOGIC_VECTOR(4 downto 0);
           Ard2  : in  STD_LOGIC_VECTOR(4 downto 0);
           Awr   : in  STD_LOGIC_VECTOR(4 downto 0);
           Din   : in  STD_LOGIC_VECTOR(31 downto 0);
           Dout1 : out STD_LOGIC_VECTOR(31 downto 0);
           Dout2 : out STD_LOGIC_VECTOR(31 downto 0)
    );
end RegisterFile;

architecture Structural of RegisterFile is

    COMPONENT Registerr
    PORT(
        CLK  : IN  std_logic;
        RST  : IN  std_logic;
        WE   : IN  std_logic;
        Data : IN  std_logic_vector(31 downto 0);
        Dout : OUT std_logic_vector(31 downto 0)
    );
    END COMPONENT;

    COMPONENT Decoder
    PORT(
        Input  : IN  std_logic_vector(4 downto 0);
        Output : OUT std_logic_vector(31 downto 0)
    );
    END COMPONENT;

    COMPONENT AND_gate_1Bit
    PORT(
        A      : IN  std_logic;
        B      : IN  std_logic;
        Output : OUT std_logic
    );
    END COMPONENT;

    TYPE LogicVector_Array_Type is array(0 to 31) of STD_LOGIC_VECTOR(31 DOWNTO 0);
    SIGNAL Registers : LogicVector_Array_Type;
    SIGNAL WE_And    : STD_LOGIC_VECTOR(31 DOWNTO 0);
    SIGNAL Reg_WE    : STD_LOGIC_VECTOR(31 DOWNTO 0);

begin

    -- Decoder: επιλεγει ποιος καταχωρητης θα γραφει
    Inst_Decoder: Decoder PORT MAP(
        Input  => Awr,
        Output => Reg_WE
    );

    -- R0 παντα 0 - ποτε δεν γραφεται
    WE_AND(0) <= '0';

    -- Registers 1-31: WE = WrEn AND Reg_WE(i)
    GENERATE_AND:
        for I in 1 to 31 generate
            Inst_AND_gate_1Bit_X: AND_gate_1Bit PORT MAP(
                A      => WrEn,
                B      => Reg_WE(I),
                Output => WE_And(I)
            );
        end generate GENERATE_AND;

    -- Register 0: παντα 0
    Inst_Regist_0: Registerr PORT MAP(
        CLK  => CLK,
        RST  => RST,
        WE   => WE_AND(0),
        Data => Din,
        Dout => Registers(0)
    );

    -- Registers 1-31
    GENERATE_REGIST:
        for I in 1 to 31 generate
            Inst_Regist_X: Registerr PORT MAP(
                CLK  => CLK,
                RST  => RST,
                WE   => WE_And(I),
                Data => Din,
                Dout => Registers(I)
            );
        end generate GENERATE_REGIST;

    -- Αναγνωση Ard1 → Dout1 (ασυγχρονη)
    Dout1 <= Registers(0)  when Ard1 = "00000" else
             Registers(1)  when Ard1 = "00001" else
             Registers(2)  when Ard1 = "00010" else
             Registers(3)  when Ard1 = "00011" else
             Registers(4)  when Ard1 = "00100" else
             Registers(5)  when Ard1 = "00101" else
             Registers(6)  when Ard1 = "00110" else
             Registers(7)  when Ard1 = "00111" else
             Registers(8)  when Ard1 = "01000" else
             Registers(9)  when Ard1 = "01001" else
             Registers(10) when Ard1 = "01010" else
             Registers(11) when Ard1 = "01011" else
             Registers(12) when Ard1 = "01100" else
             Registers(13) when Ard1 = "01101" else
             Registers(14) when Ard1 = "01110" else
             Registers(15) when Ard1 = "01111" else
             Registers(16) when Ard1 = "10000" else
             Registers(17) when Ard1 = "10001" else
             Registers(18) when Ard1 = "10010" else
             Registers(19) when Ard1 = "10011" else
             Registers(20) when Ard1 = "10100" else
             Registers(21) when Ard1 = "10101" else
             Registers(22) when Ard1 = "10110" else
             Registers(23) when Ard1 = "10111" else
             Registers(24) when Ard1 = "11000" else
             Registers(25) when Ard1 = "11001" else
             Registers(26) when Ard1 = "11010" else
             Registers(27) when Ard1 = "11011" else
             Registers(28) when Ard1 = "11100" else
             Registers(29) when Ard1 = "11101" else
             Registers(30) when Ard1 = "11110" else
             Registers(31);

    -- Αναγνωση Ard2 → Dout2 (ασυγχρονη)
    Dout2 <= Registers(0)  when Ard2 = "00000" else
             Registers(1)  when Ard2 = "00001" else
             Registers(2)  when Ard2 = "00010" else
             Registers(3)  when Ard2 = "00011" else
             Registers(4)  when Ard2 = "00100" else
             Registers(5)  when Ard2 = "00101" else
             Registers(6)  when Ard2 = "00110" else
             Registers(7)  when Ard2 = "00111" else
             Registers(8)  when Ard2 = "01000" else
             Registers(9)  when Ard2 = "01001" else
             Registers(10) when Ard2 = "01010" else
             Registers(11) when Ard2 = "01011" else
             Registers(12) when Ard2 = "01100" else
             Registers(13) when Ard2 = "01101" else
             Registers(14) when Ard2 = "01110" else
             Registers(15) when Ard2 = "01111" else
             Registers(16) when Ard2 = "10000" else
             Registers(17) when Ard2 = "10001" else
             Registers(18) when Ard2 = "10010" else
             Registers(19) when Ard2 = "10011" else
             Registers(20) when Ard2 = "10100" else
             Registers(21) when Ard2 = "10101" else
             Registers(22) when Ard2 = "10110" else
             Registers(23) when Ard2 = "10111" else
             Registers(24) when Ard2 = "11000" else
             Registers(25) when Ard2 = "11001" else
             Registers(26) when Ard2 = "11010" else
             Registers(27) when Ard2 = "11011" else
             Registers(28) when Ard2 = "11100" else
             Registers(29) when Ard2 = "11101" else
             Registers(30) when Ard2 = "11110" else
             Registers(31);

end Structural;