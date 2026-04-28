library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.STD_LOGIC_ARITH.ALL;
use IEEE.STD_LOGIC_UNSIGNED.ALL;


entity Adder4 is
    Port ( Add4_in  : in  STD_LOGIC_VECTOR (31 downto 0);
           Add4_out : out  STD_LOGIC_VECTOR (31 downto 0));
end Adder4;

architecture Behavioral of Adder4 is

SIGNAL temp: STD_LOGIC_VECTOR(31 DOWNTO 0) := (others => '0');


begin

	temp <= Add4_in + x"00000004";   -- PC + 4

	Add4_out <= temp;

end Behavioral;

