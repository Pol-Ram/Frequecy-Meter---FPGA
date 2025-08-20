----------------------------------------------------------------------------------
-- Company: 
-- Engineer: 
-- 
-- Create Date: 13.01.2025 03:49:05
-- Design Name: 
-- Module Name: edge_detector - Behavioral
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

entity edge_detector is
    Port ( clk         : in STD_LOGIC;
           init        : in STD_LOGIC;
           CE          : in STD_LOGIC;
           in_signal   : in STD_LOGIC;
           out_edge    : out STD_LOGIC
          );
end edge_detector;

architecture Behavioral of edge_detector is
    signal in_signal_s_prev : STD_LOGIC := '0'; -- Señal para almacenar el valor anterior de sig_in
    signal in_signal_s_current : STD_LOGIC := '0';
    signal out_edge_s : STD_LOGIC := '0';

begin

    out_edge <= '0' when init = '1' else (out_edge_s and CE);
     
    process(clk, init)
    begin
        if init = '1' then
            in_signal_s_prev    <='0';
            in_signal_s_current <='0';
            out_edge_s          <='0';
            
        elsif rising_edge (clk) then
            in_signal_s_prev  <= in_signal_s_current;
            in_signal_s_current <= in_signal;
            
                if in_signal_s_prev = '0' and in_signal_s_current = '1' then
                    out_edge_s <= '1'; -- Generar pulso en flanco ascendente de sig_in
                else
                    out_edge_s <= '0'; -- Mantener en 0 en otros casos
                end if;
        end if;
    end process;
    
    
--     begin
--        if rising_edge(clk) then
--            if in_signal = '1' and in_signal_prev = '0' then
--                out_edge <= '1'; -- Generar pulso en flanco ascendente de sig_in
--            else
--                out_edge <= '0'; -- Mantener en 0 en otros casos
--            end if;
--            in_signal_prev <= in_signal; -- Actualizar el valor anterior de sig_in
--        end if;
--    end process;   
    
    

end Behavioral;
