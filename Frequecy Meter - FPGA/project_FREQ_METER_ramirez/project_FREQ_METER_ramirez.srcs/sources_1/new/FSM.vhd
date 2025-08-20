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
use IEEE.STD_LOGIC_UNSIGNED.ALL;
use ieee.numeric_std.all;

entity FSM is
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
end FSM;

architecture Behavioral of FSM is

    type state_type is (RESET, IDLE, LOAD, SYNCHRO);
    signal current_state, next_state: state_type;
    -- Señales internas
    signal sauv_C1       : std_logic_vector(3 downto 0) := (others => '0');
    signal sauv_C2       : std_logic_vector(3 downto 0) := (others => '0');
    signal sauv_C3       : std_logic_vector(3 downto 0) := (others => '0');
    signal sauv_C4       : std_logic_vector(3 downto 0) := (others => '0');
    signal sauv_C5       : std_logic_vector(3 downto 0) := (others => '0');
    signal sauv_C6       : std_logic_vector(3 downto 0) := (others => '0');
    signal sauv_C7       : std_logic_vector(3 downto 0) := (others => '0');
    signal sauv_C8       : std_logic_vector(3 downto 0) := (others => '0');
    
    signal CE_prev       : STD_LOGIC := '0'; -- Señal para registrar el estado previo de CE

begin
------------------------------------------------------------------------------   
   -- BLOCK F: Máquina de estados
   process(C1, C2, C3, C4, C5, C6, C7, C8, current_state, CE_prev, CE)
   begin
        case current_state is
        when RESET => 
            sauv_C1 <= (others => '0');
            sauv_C2 <= (others => '0');
            sauv_C3 <= (others => '0');
            sauv_C4 <= (others => '0');
            sauv_C5 <= (others => '0');
            sauv_C6 <= (others => '0');
            sauv_C7 <= (others => '0');
            sauv_C8 <= (others => '0');

            next_state <= IDLE;
         
        when IDLE => 
            sauv_C1 <= (others => '0');
            sauv_C2 <= (others => '0');
            sauv_C3 <= (others => '0');
            sauv_C4 <= (others => '0');
            sauv_C5 <= (others => '0');
            sauv_C6 <= (others => '0');
            sauv_C7 <= (others => '0');
            sauv_C8 <= (others => '0');
            
            -- Detectar flanco descendente de CE
            if (CE = '0' and CE_prev = '1') then
                next_state <= LOAD;
            else
                next_state <= IDLE;
            end if;
         
        when LOAD => 
            sauv_C1 <= C1;
            sauv_C2 <= C2;
            sauv_C3 <= C3;
            sauv_C4 <= C4;
            sauv_C5 <= C5;
            sauv_C6 <= C6;
            sauv_C7 <= C7;
            sauv_C8 <= C8;

            next_state <= SYNCHRO;
           
        when SYNCHRO => 
            sauv_C1 <= sauv_C1;
            sauv_C2 <= sauv_C2;
            sauv_C3 <= sauv_C3;
            sauv_C4 <= sauv_C4;
            sauv_C5 <= sauv_C5;
            sauv_C6 <= sauv_C6;
            sauv_C7 <= sauv_C7;
            sauv_C8 <= sauv_C8;

            -- Detectar flanco ascendente de CE
            if (CE = '1' and CE_prev = '0') then
                next_state <= IDLE;
            else
                next_state <= SYNCHRO;
            end if;
                     
        when others => 
            next_state <= RESET;
        end case;
    end process;

------------------------------------------------------------------------------       
   -- BLOCK M: Registro de estado y detección de flancos
   process(clk, init)
   begin
       if init = '1' then
            current_state <= RESET;
            CE_prev <= '0'; -- Inicializar CE_prev
       elsif rising_edge(clk) then 
            current_state <= next_state;
            CE_prev <= CE; -- Registrar el estado anterior de CE
       end if;
   end process;

------------------------------------------------------------------------------   
   -- BLOCK G: Asignación concurrente de salidas
   C1_o <= sauv_C1 when current_state = SYNCHRO;
   C2_o <= sauv_C2 when current_state = SYNCHRO;              
   C3_o <= sauv_C3 when current_state = SYNCHRO;
   C4_o <= sauv_C4 when current_state = SYNCHRO; 
   C5_o <= sauv_C5 when current_state = SYNCHRO;
   C6_o <= sauv_C6 when current_state = SYNCHRO;               
   C7_o <= sauv_C7 when current_state = SYNCHRO;
   C8_o <= sauv_C8 when current_state = SYNCHRO;  
                      

end Behavioral;

