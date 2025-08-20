----------------------------------------------------------------------------------
-- Company: 
-- Engineer: 
-- 
-- Create Date: 21.01.2025 13:57:24
-- Design Name: 
-- Module Name: tb_complete_counter - Behavioral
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

entity tb_complete_counter is
--  Port ( );
end tb_complete_counter;

architecture Behavioral of tb_complete_counter is

    component complete_counter
    Port (
        clk               : in STD_LOGIC;
        init              : in STD_LOGIC;
        ce                : in STD_LOGIC;
        in_signal         : in STD_LOGIC;
        unit              : out STD_LOGIC_VECTOR (3 downto 0);
        ten               : out STD_LOGIC_VECTOR (3 downto 0);
        hundred           : out STD_LOGIC_VECTOR (3 downto 0);
        thousand          : out STD_LOGIC_VECTOR (3 downto 0);
        ten_thousand      : out STD_LOGIC_VECTOR (3 downto 0);
        hundred_thousand  : out STD_LOGIC_VECTOR (3 downto 0);
        million           : out STD_LOGIC_VECTOR (3 downto 0);
        ten_million       : out STD_LOGIC_VECTOR (3 downto 0);
        pg_tm             : out STD_LOGIC
    );
    end component;

    -- Signals to connect to the UUT
    signal clk               : STD_LOGIC := '0';
    signal init              : STD_LOGIC := '0';
    signal ce                : STD_LOGIC := '0';
    signal in_signal         : STD_LOGIC := '0';
    signal unit              : STD_LOGIC_VECTOR (3 downto 0);
    signal ten               : STD_LOGIC_VECTOR (3 downto 0);
    signal hundred           : STD_LOGIC_VECTOR (3 downto 0);
    signal thousand          : STD_LOGIC_VECTOR (3 downto 0);
    signal ten_thousand      : STD_LOGIC_VECTOR (3 downto 0);
    signal hundred_thousand  : STD_LOGIC_VECTOR (3 downto 0);
    signal million           : STD_LOGIC_VECTOR (3 downto 0);
    signal ten_million       : STD_LOGIC_VECTOR (3 downto 0);
    signal pg_tm             : STD_LOGIC;

    -- Clock period constant
    constant clk_period : time := 10 ns;
    constant CE_sig_period : time := 1000 ms;
    constant IN_sig_period : time := 8000 ns;
    
begin

    -- Instantiate the Unit Under Test (UUT)
    uut: complete_counter
        Port map (
            clk => clk,
            init => init,
            ce => ce,
            in_signal => in_signal,
            unit => unit,
            ten => ten,
            hundred => hundred,
            thousand => thousand,
            ten_thousand => ten_thousand,
            hundred_thousand => hundred_thousand,
            million => million,
            ten_million => ten_million,
            pg_tm => pg_tm
        );

    -- Clock process definition
    clk_process : process
    begin
        while true loop
            clk <= '0';
            wait for clk_period / 2;
            clk <= '1';
            wait for clk_period / 2;
        end loop;
    end process;
    
    CE_signal_process : process
    begin
        wait for 200ns;
        CE <= '1';
        wait for CE_sig_period;
        CE <= '0';
        wait for CE_sig_period;
    end process;
    
    IN_signal_process : process
    begin
        in_signal <= '1';
        wait for IN_sig_period/2;
        in_signal <= '0';
        wait for IN_sig_period/2;
    end process;   

    -- Stimulus process
    stim_proc: process
    begin
        -- Inicializar entradas
        init <= '1';
        wait for 20ns;
        init <= '0';
        wait for 20ns;
        
        
        wait;
    end process;

end Behavioral;
