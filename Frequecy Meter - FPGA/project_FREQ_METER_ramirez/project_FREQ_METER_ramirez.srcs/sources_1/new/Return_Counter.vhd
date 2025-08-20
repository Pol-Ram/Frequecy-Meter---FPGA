----------------------------------------------------------------------------------
-- Company: 
-- Engineer: 
-- 
-- Create Date: 22.01.2025 12:51:36
-- Design Name: 
-- Module Name: Return_Counter - Behavioral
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



entity Return_Counter is
    Port ( clk           : in  STD_LOGIC;
           init          : in  STD_LOGIC;
           CE            : in STD_LOGIC;
           back_counter  : out STD_LOGIC
           );
end Return_Counter;



architecture Behavioral of Return_Counter is

signal CE_signal_prev : STD_LOGIC := '0'; 

begin
    process(clk)
    begin
        if rising_edge(clk) then
            if CE = '1' and CE_signal_prev = '0' then
                back_counter <= '1'; -- Generar pulso en flanco ascendente de sig_in
            else
                back_counter <= '0'; -- Mantener en 0 en otros casos
            end if;
            CE_signal_prev <= CE; -- Actualizar el valor anterior de sig_in
        end if;
    end process;

end Behavioral;
