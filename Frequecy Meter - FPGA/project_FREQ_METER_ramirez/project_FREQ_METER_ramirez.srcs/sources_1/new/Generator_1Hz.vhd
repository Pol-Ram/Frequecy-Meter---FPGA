----------------------------------------------------------------------------------
-- Company: 
-- Engineer: 
-- 
-- Create Date: 13.01.2025 03:48:42
-- Design Name: 
-- Module Name: clk_divider_1Hz - Behavioral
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
use IEEE.STD_LOGIC_ARITH.ALL;
use IEEE.STD_LOGIC_UNSIGNED.ALL;

entity Generator_1Hz is
    Port ( clk        : in  STD_LOGIC;
           init       : in  STD_LOGIC;
           CE         : out STD_LOGIC);
end Generator_1Hz;

architecture Behavioral of Generator_1Hz is
    signal count : integer := 0;  -- contador para dividir el reloj
    constant MAX_COUNT : integer := 100000000;  -- contador para dividir 100 MHz a 1 Hz
    --constant MAX_COUNT : integer := 50000;  -- contador para dividir 100 MHz a 1 kHz 50.000
    signal clk_int : STD_LOGIC := '1';  -- Inicializar a '1' para comenzar encendido
begin

    process(clk, init)
    begin
        if init = '1' then
            count <= 0;
            clk_int <= '1';  -- Resetear la señal interna a '1'
        elsif rising_edge(clk) then
            if count = MAX_COUNT then
                clk_int <= not clk_int;  -- Toggle la señal interna
                count <= 0;  -- Reiniciar contador
            else
                count <= count + 1;  -- Incrementar contador
            end if;
        end if;
    end process;

    CE <= clk_int;  -- Asignar la señal interna a la salida

end Behavioral;

