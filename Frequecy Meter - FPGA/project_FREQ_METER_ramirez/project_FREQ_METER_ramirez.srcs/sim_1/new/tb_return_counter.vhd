----------------------------------------------------------------------------------
-- Company: 
-- Engineer: 
-- 
-- Create Date: 22.01.2025 12:59:34
-- Design Name: 
-- Module Name: tb_return_counter - Behavioral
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


entity tb_return_counter is
--  Port ( );
end tb_return_counter;

architecture Behavioral of tb_return_counter is

    component return_counter
    Port ( clk           : in  STD_LOGIC;
           init          : in  STD_LOGIC;
           CE            : in STD_LOGIC;
           back_counter  : out STD_LOGIC
           );
    end component;
    
    
    -- Declaración de señales para conectar al DUT
    signal clk           : STD_LOGIC := '0';
    signal init          : STD_LOGIC := '0';
    signal CE            : STD_LOGIC := '0';
    signal back_counter  : STD_LOGIC;

    -- Constante para el período del reloj
    constant CLK_PERIOD : time := 10 ns; -- Período del reloj de 10 ns
    constant CE_sig_period : time := 500 ns;
    
begin

    -- Instancia del módulo bajo prueba (DUT)
    uut: entity work.return_counter
        port map (
            clk          => clk,
            init         => init,
            CE           => CE,
            back_counter => back_counter
        );

    -- Generador de reloj
    clk_process: process
    begin
        while true loop
            clk <= '0';
            wait for CLK_PERIOD / 2;
            clk <= '1';
            wait for CLK_PERIOD / 2;
        end loop;
    end process;


    -- Estímulos de prueba
    stim_proc: process
    begin
        CE <= '1';
        wait for CE_sig_period/2;
        CE <= '0';
        wait for CE_sig_period/2;

    end process;

end Behavioral;
