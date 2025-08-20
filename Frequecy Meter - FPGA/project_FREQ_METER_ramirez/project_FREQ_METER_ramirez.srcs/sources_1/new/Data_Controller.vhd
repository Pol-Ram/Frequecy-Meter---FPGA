----------------------------------------------------------------------------------
-- Company: 
-- Engineer: 
-- 
-- Create Date: 17.01.2025 03:04:29
-- Design Name: 
-- Module Name: Data_Controller - Behavioral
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

--entity of the module: Data_Controller
entity Data_Controller is
    Port ( C1      : in STD_LOGIC_VECTOR (3 downto 0);
           C2      : in STD_LOGIC_VECTOR (3 downto 0);
           C3      : in STD_LOGIC_VECTOR (3 downto 0);
           C4      : in STD_LOGIC_VECTOR (3 downto 0);
           C5      : in STD_LOGIC_VECTOR (3 downto 0);
           C6      : in STD_LOGIC_VECTOR (3 downto 0);
           C7      : in STD_LOGIC_VECTOR (3 downto 0);
           C8      : in STD_LOGIC_VECTOR (3 downto 0);

           AN        : in STD_LOGIC_VECTOR (7 downto 0);
           data      : out STD_LOGIC_VECTOR (3 downto 0)

           );
end Data_Controller;


architecture Behavioral of Data_Controller is

begin
    --Mux process
    process(AN)
    begin
        -- Selection of data and dp_int according to the value of AN
        case AN is
            when "11111110" => 
                            data <= C1; --unit
            when "11111101" => 
                            data <= C2;   --ten       
            when "11111011" => 
                            data <= C3; --hundred
            when "11110111" => 
                            data <= C4; --thousand
            when "11101111" => 
                            data <= C5;
            when "11011111" =>
                            data <= C6; 
            when "10111111" =>
                            data <= C7;  
            when "01111111" => 
                            data <= C8; 
            when others => 
            data <= "0000";  -- The default value is 0
        end case;   
    end process;
end Behavioral;