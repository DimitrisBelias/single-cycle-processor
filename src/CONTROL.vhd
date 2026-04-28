library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity CONTROL is
    Port ( 
        CLK           : in  STD_LOGIC;
        RESET         : in  STD_LOGIC;
        Instr         : in  STD_LOGIC_VECTOR(31 downto 0);
        Zero          : in  STD_LOGIC;
        Ovf           : in  STD_LOGIC;
        Cout          : in  STD_LOGIC;
        ALU_func      : out STD_LOGIC_VECTOR(3 downto 0);
        ALU_Bin_sel   : out STD_LOGIC;
        RF_WrData_sel : out STD_LOGIC;
        RF_B_sel      : out STD_LOGIC;
        RF_WrEn       : out STD_LOGIC;
        PC_Sel        : out STD_LOGIC;
        PC_LdEn       : out STD_LOGIC;
        ByteOp        : out STD_LOGIC;
        Mem_WrEn      : out STD_LOGIC
    );
end CONTROL;

architecture Behavioral of CONTROL is

begin

    PROCESS(Instr, Zero, Reset)
    begin

        IF Reset = '1' THEN
            ALU_func      <= "0000";
            ALU_Bin_sel   <= '0';
            RF_WrData_sel <= '0';
            RF_B_sel      <= '0';
            RF_WrEn       <= '0';
            PC_Sel        <= '0';
            PC_LdEn       <= '0';
            Mem_WrEn      <= '0';
            ByteOp        <= '0';

        ELSE
            case Instr(31 downto 26) is

                
                -- R-type: add, sub, and, or, not, sra, srl, sll, rol, ror
                -- Opcode = 100000
                -- ALU_func παιρνει απο Func field (bits 3-0)
               
                when "100000" =>
                    ALU_func      <= Instr(3 downto 0);
                    ALU_Bin_sel   <= '0';   
                    RF_WrData_sel <= '0';   
                    RF_B_sel      <= '0';   
                    RF_WrEn       <= '1';   
                    PC_Sel        <= '0';   
                    PC_LdEn       <= '1';
                    Mem_WrEn      <= '0';
                    ByteOp        <= '0';

                
                -- LI: RF[rd] = SignExtend(Imm)
                -- Opcode = 111000
                -- ALU: 0 + Immed = Immed (ADD με R0)
               
                when "111000" =>
                    ALU_func      <= "0000"; 
                    ALU_Bin_sel   <= '1';   
                    RF_WrData_sel <= '0';    
                    RF_B_sel      <= '0';
                    RF_WrEn       <= '1';
                    PC_Sel        <= '0';
                    PC_LdEn       <= '1';
                    Mem_WrEn      <= '0';
                    ByteOp        <= '0';

               
                -- LUI: RF[rd] = Imm << 16 (zero fill)
                -- Opcode = 111001
                -- Το shift γινεται στον Immed_Extender
                -- ALU: 0 + Immed = Immed
               
                when "111001" =>
                    ALU_func      <= "0000";
                    ALU_Bin_sel   <= '1';   
                    RF_WrData_sel <= '0';    
                    RF_B_sel      <= '0';
                    RF_WrEn       <= '1';
                    PC_Sel        <= '0';
                    PC_LdEn       <= '1';
                    Mem_WrEn      <= '0';
                    ByteOp        <= '0';

                
                -- ADDI: RF[rd] = RF[rs] + SignExtend(Imm)
                -- Opcode = 110000
               
                when "110000" =>
                    ALU_func      <= "0000";
                    ALU_Bin_sel   <= '1';    
                    RF_WrData_sel <= '0';    
                    RF_B_sel      <= '0';
                    RF_WrEn       <= '1';
                    PC_Sel        <= '0';
                    PC_LdEn       <= '1';
                    Mem_WrEn      <= '0';
                    ByteOp        <= '0';

              
                -- ANDI: RF[rd] = RF[rs] & ZeroFill(Imm)
                -- Opcode = 110010
               
                when "110010" =>
                    ALU_func      <= "0010"; 
                    ALU_Bin_sel   <= '1';    
                    RF_WrData_sel <= '0';    
                    RF_B_sel      <= '0';
                    RF_WrEn       <= '1';
                    PC_Sel        <= '0';
                    PC_LdEn       <= '1';
                    Mem_WrEn      <= '0';
                    ByteOp        <= '0';

              
                -- ORI: RF[rd] = RF[rs] | ZeroFill(Imm)
                -- Opcode = 110011
           
                when "110011" =>
                    ALU_func      <= "0011"; 
                    ALU_Bin_sel   <= '1';    
                    RF_WrData_sel <= '0';    
                    RF_B_sel      <= '0';
                    RF_WrEn       <= '1';
                    PC_Sel        <= '0';
                    PC_LdEn       <= '1';
                    Mem_WrEn      <= '0';
                    ByteOp        <= '0';

                -- B: PC = PC + 4 + (SignExtend(Imm) << 2)
                -- Opcode = 111111
            
                when "111111" =>
                    ALU_func      <= "0000";
                    ALU_Bin_sel   <= '0';
                    RF_WrData_sel <= '0';
                    RF_B_sel      <= '0';
                    RF_WrEn       <= '0';  
                    PC_Sel        <= '1';   
                    PC_LdEn       <= '1';
                    Mem_WrEn      <= '0';
                    ByteOp        <= '0';

             
                -- BEQ: if RF[rs]==RF[rd] → branch
                -- Opcode = 010000
                -- ALU κανει SUB, αν Zero=1 → ισοι → branch
              
                when "010000" =>
                    ALU_func      <= "0001"; 
                    ALU_Bin_sel   <= '0';    
                    RF_WrData_sel <= '0';
                    RF_B_sel      <= '1';   
                    RF_WrEn       <= '0';    
                    PC_Sel        <= Zero;   
                    PC_LdEn       <= '1';
                    Mem_WrEn      <= '0';
                    ByteOp        <= '0';

         
                -- BNE: if RF[rs]!=RF[rd] → branch
                -- Opcode = 010001
                -- ALU κανει SUB, αν Zero=0 → διαφορετικοι → branch
             
                when "010001" =>
                    ALU_func      <= "0001"; 
                    ALU_Bin_sel   <= '0';    
                    RF_WrData_sel <= '0';
                    RF_B_sel      <= '1';    
                    RF_WrEn       <= '0';
                    PC_Sel        <= not Zero; 
                    PC_LdEn       <= '1';
                    Mem_WrEn      <= '0';
                    ByteOp        <= '0';

              
                -- LB: RF[rd] = ZeroFill & MEM[RF[rs]+SignExtend(Imm)](7-0)
                -- Opcode = 000011
             
                when "000011" =>
                    ALU_func      <= "0000"; 
                    ALU_Bin_sel   <= '1';   
                    RF_WrData_sel <= '1';   
                    RF_B_sel      <= '0';
                    RF_WrEn       <= '1';    
                    PC_Sel        <= '0';
                    PC_LdEn       <= '1';
                    Mem_WrEn      <= '0';    
                    ByteOp        <= '1';    


                -- SB: MEM[RF[rs]+SignExtend(Imm)] = RF[rd](7-0)
                -- Opcode = 000111
       
                when "000111" =>
                    ALU_func      <= "0000"; 
                    ALU_Bin_sel   <= '1';  
                    RF_WrData_sel <= '0';
                    RF_B_sel      <= '1';    
                    RF_WrEn       <= '0';    
                    PC_Sel        <= '0';
                    PC_LdEn       <= '1';
                    Mem_WrEn      <= '1';    
                    ByteOp        <= '1';    

           
                -- LW: RF[rd] = MEM[RF[rs]+SignExtend(Imm)]
                -- Opcode = 001111
      
                when "001111" =>
                    ALU_func      <= "0000"; 
                    ALU_Bin_sel   <= '1';   
                    RF_WrData_sel <= '1';    
                    RF_B_sel      <= '0';
                    RF_WrEn       <= '1';    
                    PC_Sel        <= '0';
                    PC_LdEn       <= '1';
                    Mem_WrEn      <= '0';    
                    ByteOp        <= '0';    

           
                -- SW: MEM[RF[rs]+SignExtend(Imm)] = RF[rd]
                -- Opcode = 011111
        
                when "011111" =>
                    ALU_func      <= "0000"; 
                    ALU_Bin_sel   <= '1';   
                    RF_WrData_sel <= '0';
                    RF_B_sel      <= '1';    
                    RF_WrEn       <= '0';    
                    PC_Sel        <= '0';
                    PC_LdEn       <= '1';
                    Mem_WrEn      <= '1';    
                    ByteOp        <= '0';   

           
                -- NOP ή αγνωστη εντολη (000000 = NOP)
          
                when others =>
                    ALU_func      <= "0000";
                    ALU_Bin_sel   <= '0';
                    RF_WrData_sel <= '0';
                    RF_B_sel      <= '0';
                    RF_WrEn       <= '0';
                    PC_Sel        <= '0';
                    PC_LdEn       <= '1';  
                    Mem_WrEn      <= '0';
                    ByteOp        <= '0';

            end case;
        end if;

    END PROCESS;

end Behavioral;