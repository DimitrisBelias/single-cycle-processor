library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity AND_gate_1Bit is
    Port ( A : in  STD_LOGIC;
           B : in  STD_LOGIC;
           Output : out  STD_LOGIC);
end AND_gate_1Bit;

architecture Structural of AND_gate_1Bit is

begin

	Output <= A and B;

end Structural;

