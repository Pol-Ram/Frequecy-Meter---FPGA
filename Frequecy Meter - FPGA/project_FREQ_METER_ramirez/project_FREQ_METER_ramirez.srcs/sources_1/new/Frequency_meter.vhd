----------------------------------------------------------------------------------
-- Company: 
-- Engineer: 
-- 
-- Create Date: 17.01.2025 05:24:22
-- Design Name: 
-- Module Name: Frequency_meter - Behavioral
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


entity Frequency_meter is
    Port (
        clk                 : in  STD_LOGIC;  
        init                : in  STD_LOGIC;         
        in_signal           : in  STD_LOGIC;        

        BCD                 : out STD_LOGIC_VECTOR (6 downto 0);
        AN                  : out STD_LOGIC_VECTOR (7 downto 0);
        pg_tm               : out  STD_LOGIC    
    );
end Frequency_meter;

architecture Behavioral of Frequency_meter is

    signal CE_signal            : STD_LOGIC := '0';
    signal edge_signal          : STD_LOGIC := '0';

    signal back_counter_signal  : STD_LOGIC := '0';
    
signal C1_s_1 : STD_LOGIC_VECTOR(3 downto 0);
signal C2_s_1 : STD_LOGIC_VECTOR(3 downto 0);
signal C3_s_1 : STD_LOGIC_VECTOR(3 downto 0);
signal C4_s_1 : STD_LOGIC_VECTOR(3 downto 0);
signal C5_s_1 : STD_LOGIC_VECTOR(3 downto 0);
signal C6_s_1 : STD_LOGIC_VECTOR(3 downto 0);
signal C7_s_1 : STD_LOGIC_VECTOR(3 downto 0);
signal C8_s_1 : STD_LOGIC_VECTOR(3 downto 0);


signal C1_s_2 : STD_LOGIC_VECTOR(3 downto 0);
signal C2_s_2 : STD_LOGIC_VECTOR(3 downto 0);
signal C3_s_2 : STD_LOGIC_VECTOR(3 downto 0);
signal C4_s_2 : STD_LOGIC_VECTOR(3 downto 0);
signal C5_s_2 : STD_LOGIC_VECTOR(3 downto 0);
signal C6_s_2 : STD_LOGIC_VECTOR(3 downto 0);
signal C7_s_2 : STD_LOGIC_VECTOR(3 downto 0);
signal C8_s_2 : STD_LOGIC_VECTOR(3 downto 0);

    
    component complete_counter is
    Port (
        clk              : in  STD_LOGIC;
        init             : in  STD_LOGIC;
        CE               : in  STD_LOGIC;
        in_signal        : in  STD_LOGIC;
        back_counter     : in  STD_LOGIC;
        unit             : out STD_LOGIC_VECTOR (3 downto 0);  -- Salida de unidades
        ten              : out STD_LOGIC_VECTOR (3 downto 0);  -- Salida de decenas
        hundred          : out STD_LOGIC_VECTOR (3 downto 0);  -- Salida de centenas
        thousand         : out STD_LOGIC_VECTOR (3 downto 0);  -- Salida de miles
        ten_thousand     : out STD_LOGIC_VECTOR (3 downto 0); -- Salida de diez miles
        hundred_thousand : out STD_LOGIC_VECTOR (3 downto 0); -- Salida de cien miles
        million          : out STD_LOGIC_VECTOR (3 downto 0);  -- Salida de millones
        ten_million      : out STD_LOGIC_VECTOR (3 downto 0);  -- Salida de diez millones
        pg_tm            : out STD_LOGIC                        -- Señal de desbordamiento de 10 millones
    );
    end component;
               
    component Generator_1Hz is
    Port ( clk        : in  STD_LOGIC;
           init       : in  STD_LOGIC;
           CE         : out STD_LOGIC);
    end component;
    
    component edge_detector is
    Port ( clk         : in STD_LOGIC;
           init        : in STD_LOGIC;
           CE          : in STD_LOGIC;
           in_signal   : in STD_LOGIC;
           out_edge    : out STD_LOGIC
          );
    end component;

    component FSM is
    Port ( clk          : in STD_LOGIC;
           init         : in STD_LOGIC;
           CE           : in STD_LOGIC;
           C1           : in STD_LOGIC_VECTOR (3 downto 0);
           C2           : in STD_LOGIC_VECTOR (3 downto 0);
           C3           : in STD_LOGIC_VECTOR (3 downto 0);
           C4           : in STD_LOGIC_VECTOR (3 downto 0);
           C5           : in STD_LOGIC_VECTOR (3 downto 0);
           C6           : in STD_LOGIC_VECTOR (3 downto 0);
           C7           : in STD_LOGIC_VECTOR (3 downto 0);
           C8           : in STD_LOGIC_VECTOR (3 downto 0);
           
           C1_o     : out STD_LOGIC_VECTOR (3 downto 0);
           C2_o     : out STD_LOGIC_VECTOR (3 downto 0);
           C3_o     : out STD_LOGIC_VECTOR (3 downto 0);
           C4_o     : out STD_LOGIC_VECTOR (3 downto 0);
           C5_o     : out STD_LOGIC_VECTOR (3 downto 0);
           C6_o     : out STD_LOGIC_VECTOR (3 downto 0);
           C7_o     : out STD_LOGIC_VECTOR (3 downto 0);
           C8_o     : out STD_LOGIC_VECTOR (3 downto 0)
         );
    end component;

    component Display_Module is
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
    end component;  

    component Return_Counter is
    Port ( clk            : in STD_LOGIC;
           init           : in STD_LOGIC;
           CE             : in STD_LOGIC;
           back_counter   : out STD_LOGIC
          );
    end component;        
                        
begin
    U1: complete_counter
        Port map(
            clk => clk,
            init => init,
            back_counter => back_counter_signal,
            in_signal => edge_signal,
            CE => CE_signal,
            unit => C1_s_1,
            ten => C2_s_1,
            hundred => C3_s_1,
            thousand => C4_s_1,
            ten_thousand => C5_s_1,
            hundred_thousand => C6_s_1,
            million => C7_s_1,
            ten_million => C8_s_1,
            pg_tm => pg_tm
        );
        
    U2: Generator_1Hz
        Port map(
            clk => clk,
            init => init,
            CE => CE_signal
        );       

    U3: edge_detector
        Port map(
            clk  => clk,
            init => init,
            CE   => CE_signal,
            in_signal => in_signal,  
            out_edge => edge_signal
        ); 

    U4: FSM
        Port map(
            clk => clk,
            init => init,
            CE => CE_signal,
         
            C1 => C1_s_1,
            C2 => C2_s_1,
            C3 => C3_s_1,
            C4 => C4_s_1,
            C5 => C5_s_1,
            C6 => C6_s_1,
            C7 => C7_s_1,
            C8 => C8_s_1,
            
            
            C1_o => C1_s_2,
            C2_o => C2_s_2,
            C3_o => C3_s_2,
            C4_o => C4_s_2,
            C5_o => C5_s_2,
            C6_o => C6_s_2,
            C7_o => C7_s_2,
            C8_o => C8_s_2
        );           

    U5: Display_Module
        Port map(
            clk => clk,
            init => init,

         
            C1 => C1_s_2,
            C2 => C2_s_2,
            C3 => C3_s_2,
            C4 => C4_s_2,
            C5 => C5_s_2,
            C6 => C6_s_2,
            C7 => C7_s_2,
            C8 => C8_s_2,
            
            
            BCD => BCD,
            AN => AN
        ); 
 
    U6: Return_Counter
        Port map(
            clk => clk,
            init => init,  
            CE => CE_signal,
            back_counter => back_counter_signal
        );                        
end Behavioral;