--simulate at 3000ns
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.STD_LOGIC_UNSIGNED.ALL;
use ieee.numeric_std.all;

entity tb_FSM is
-- No tiene puertos
end tb_FSM;

architecture Behavioral of tb_FSM is
    -- Señales internas para conectar con la UUT
    signal clk     : std_logic := '0';
    signal init    : std_logic := '0';
    signal CE      : std_logic := '0';
    signal C1      : std_logic_vector(3 downto 0) := (others => '0');
    signal C2      : std_logic_vector(3 downto 0) := (others => '0');
    signal C3      : std_logic_vector(3 downto 0) := (others => '0');
    signal C4      : std_logic_vector(3 downto 0) := (others => '0');
    signal C5      : std_logic_vector(3 downto 0) := (others => '0');
    signal C6      : std_logic_vector(3 downto 0) := (others => '0');
    signal C7      : std_logic_vector(3 downto 0) := (others => '0');
    signal C8      : std_logic_vector(3 downto 0) := (others => '0');
    
    signal C1_o    : std_logic_vector(3 downto 0);
    signal C2_o    : std_logic_vector(3 downto 0);
    signal C3_o    : std_logic_vector(3 downto 0);
    signal C4_o    : std_logic_vector(3 downto 0);
    signal C5_o    : std_logic_vector(3 downto 0);
    signal C6_o    : std_logic_vector(3 downto 0);
    signal C7_o    : std_logic_vector(3 downto 0);
    signal C8_o    : std_logic_vector(3 downto 0);

    -- Período del reloj
    constant clk_period : time := 10 ns;  -- 100 MHz

begin

    uut: entity work.FSM
            port map (
                clk     => clk,
                init    => init,
                CE      => CE,
                C1      => C1,
                C2      => C2,
                C3      => C3,
                C4      => C4,
                C5      => C5,
                C6      => C6,
                C7      => C7,
                C8      => C8,
    
                C1_o    => C1_o,
                C2_o    => C2_o,
                C3_o    => C3_o,
                C4_o    => C4_o,
                C5_o    => C5_o,
                C6_o    => C6_o,
                C7_o    => C7_o,
                C8_o    => C8_o
            );
    -- Generador de reloj
    clk_process : process
    begin
        clk <= '0';
        wait for clk_period / 2;
        clk <= '1';
        wait for clk_period / 2;
    end process;

    CE_clk : process
    begin
        CE <= '0';
        wait for 500ns;
        CE <= '1';
        wait for 500ns;
    end process;
    -- Instancia de la UUT
    

    -- Generador de estímulos
    stim_proc: process
    begin
        -- Reinicio del sistema
        init <= '1';
        wait for clk_period;
        init <= '0';
        wait for clk_period;

        -- Caso de prueba 1
        C1 <= "0000";  
        C2 <= "0110";  
        C3 <= "0101";  
        C4 <= "0101"; 
        C5 <= "0001";  
        C6 <= "0000";  
        C7 <= "0000";  
        C8 <= "0000";         
        
        wait for 700ns;              
   


        C1 <= "1001";  
        C2 <= "0100";  
        C3 <= "0111";  
        C4 <= "0000"; 
        C5 <= "0110";  
        C6 <= "0101";  
        C7 <= "0001";  
        C8 <= "0000"; 

        wait for 700ns;              

        
        C1 <= "0000";  
        C2 <= "0000";  
        C3 <= "0000";  
        C4 <= "0000"; 
        C5 <= "0000";  
        C6 <= "0000";  
        C7 <= "0000";  
        C8 <= "0001"; 

        wait for 700ns;              
    
        
        C1 <= "0111";  
        C2 <= "0111";  
        C3 <= "0111";  
        C4 <= "0111"; 
        C5 <= "0111";  
        C6 <= "0111";  
        C7 <= "0000";  
        C8 <= "0000"; 

        wait for 700ns;              

        C1 <= "0000";  
        C2 <= "0101";  
        C3 <= "0101";  
        C4 <= "0011"; 
        C5 <= "0100";  
        C6 <= "0110";  
        C7 <= "0001";  
        C8 <= "0010"; 

        wait for 700ns; 
                 
        wait;
    end process;
end Behavioral;