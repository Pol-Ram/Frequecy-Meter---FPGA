----------------------------------------------------------------------------------
-- Company: 
-- Engineer: 
-- 
-- Create Date: 17.01.2025 03:02:50
-- Design Name: 
-- Module Name: BCD_decoder - Behavioral
-- Project Name: 
-- Target Devices: 
-- Tool Versions: 
-- Description: 
-- 
-- Dependencies: 
-- 
-- Revision:
-- Revision 0.01 - File Created
-- Additional Comments:
-- 
----------------------------------------------------------------------------------


library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;

--entity of the module: BCD_decoder
entity BCD_decoder is
    Port ( data   : in STD_LOGIC_VECTOR (3 downto 0);
           BCD    : out STD_LOGIC_VECTOR (6 downto 0)
           );
end BCD_decoder;


architecture Behavioral of BCD_decoder is
begin
--connection dp_int to dp
--dp <= dp_int;

    process(data)
    begin
        --selection of the value in the 7-seg display
        case data is
            when "0000" =>  -- BCD 0
                BCD <= "0000001";
            when "0001" =>  -- BCD 1
                BCD <= "1001111";
            when "0010" =>  -- BCD 2
                BCD <= "0010010";
            when "0011" =>  -- BCD 3
                BCD <= "0000110";
            when "0100" =>  -- BCD 4
                BCD <= "1001100";
            when "0101" =>  -- BCD 5
                BCD <= "0100100";
            when "0110" =>  -- BCD 6
                BCD <= "0100000";
            when "0111" =>  -- BCD 7
                BCD <= "0001111";
            when "1000" =>  -- BCD 8
                BCD <= "0000000";
            when "1001" =>  -- BCD 9
                BCD <= "0000100";
            when others =>  
                BCD <= "0110000"; -- If there's another input, the output is the letter "E"
        end case;
    end process;
end Behavioral;