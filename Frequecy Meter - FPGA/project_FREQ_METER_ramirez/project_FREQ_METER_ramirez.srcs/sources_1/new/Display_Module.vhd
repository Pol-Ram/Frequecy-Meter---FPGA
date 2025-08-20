----------------------------------------------------------------------------------
-- Company: 
-- Engineer: 
-- 
-- Create Date: 17.01.2025 03:05:20
-- Design Name: 
-- Module Name: Display_Module - Behavioral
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

--libraries
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

--entity of the top layer: Display_Module
entity Display_Module is
    Port ( C1        : in STD_LOGIC_VECTOR (3 downto 0);
           C2        : in STD_LOGIC_VECTOR (3 downto 0);
           C3        : in STD_LOGIC_VECTOR (3 downto 0);
           C4        : in STD_LOGIC_VECTOR (3 downto 0);
           C5        : in STD_LOGIC_VECTOR (3 downto 0); 
           C6        : in STD_LOGIC_VECTOR (3 downto 0); 
           C7        : in STD_LOGIC_VECTOR (3 downto 0);
           C8        : in STD_LOGIC_VECTOR (3 downto 0);
          
           init      : in STD_LOGIC;
           clk       : in STD_LOGIC;
           BCD       : out STD_LOGIC_VECTOR (6 downto 0);

           AN        : out STD_LOGIC_VECTOR (7 downto 0)
           );

end Display_Module;

architecture Behavioral of Display_Module is

--signals between blocks
signal AN_signal   : STD_LOGIC_VECTOR(7 downto 0);
signal data_signal : STD_LOGIC_VECTOR(3 downto 0);


--component of Data_Controller
component Data_Controller is
    Port ( C1        : in STD_LOGIC_VECTOR (3 downto 0);
           C2        : in STD_LOGIC_VECTOR (3 downto 0);
           C3        : in STD_LOGIC_VECTOR (3 downto 0);
           C4        : in STD_LOGIC_VECTOR (3 downto 0);
           C5        : in STD_LOGIC_VECTOR (3 downto 0);
           C6        : in STD_LOGIC_VECTOR (3 downto 0);
           C7        : in STD_LOGIC_VECTOR (3 downto 0);
           C8        : in STD_LOGIC_VECTOR (3 downto 0);
           --dp_vector : in STD_LOGIC_VECTOR (3 downto 0);
           AN        : in STD_LOGIC_VECTOR (7 downto 0);
           data      : out STD_LOGIC_VECTOR (3 downto 0)
           --dp_int    : out STD_LOGIC
           );
end component;

--component of BCD_decoder
component BCD_decoder is
    Port ( data   : in STD_LOGIC_VECTOR (3 downto 0);
           BCD    : out STD_LOGIC_VECTOR (6 downto 0)
           );
end component;

--component of AN_generator
component AN_generator is
    Port ( clk    : in  STD_LOGIC;  -- Reloj principal
           init   : in  STD_LOGIC;  -- Señal de reinicio
           AN     : out STD_LOGIC_VECTOR (7 downto 0) -- Bus de salida
         );
end component;


begin
    -- AN intermediate signal
    AN <= AN_signal;
    
    --Instance of the module Data_Controller
    U1: Data_Controller
        Port map(
            C1 => C1,
            C2 => C2,
            C3 => C3,
            C4 => C4,
            C5 => C5,
            C6 => C6,
            C7 => C7,
            C8 => C8,
            --dp_vector => dp_vector,
            AN => AN_signal,
            data => data_signal 
            --dp_int => dp_signal
        );
        
    --Instance of the module BCD_decoder   
    U2: BCD_decoder
        Port map(
            data => data_signal,
            --dp_int => dp_signal,
            BCD => BCD
            --dp => dp
        );   
        
    --Instance of the Block AN_generator
    U3: AN_generator
        Port map(
            init => init,
            clk => clk,
            AN => AN_signal 
        );   
        
end Behavioral;

