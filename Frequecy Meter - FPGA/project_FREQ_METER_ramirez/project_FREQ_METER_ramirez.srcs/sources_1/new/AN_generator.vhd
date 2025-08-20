----------------------------------------------------------------------------------
-- Company: 
-- Engineer: 
-- 
-- Create Date: 17.01.2025 03:01:57
-- Design Name: 
-- Module Name: AN_generator - Behavioral
-- Project Name: 
-- Target Devices: 
-- Tool Versions: 
-- Description: 
----------------------------------------------------------------------------------

library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

--entity of the module: AN_generator
entity AN_generator is
    Port (
        clk         : in  STD_LOGIC;  -- Main clock
        init        : in  STD_LOGIC;  -- Reset signal
        AN          : out STD_LOGIC_VECTOR (7 downto 0) -- AN bus output
    );
end AN_generator;

architecture Behavioral of AN_generator is

--Intermediate signal for the clock divided
signal clk_divided_signal : STD_LOGIC;

--component of clk_divider
    component clk_divider is
    Port (
        clk         : in STD_LOGIC; 
        init        : in STD_LOGIC;
        clk_divided : out STD_LOGIC
        );
    end component;

--component of AN_counter 
    component AN_counter is
    Port(
        clk         : in STD_LOGIC; 
        init        : in STD_LOGIC;
        clk_divided : in STD_LOGIC;
        AN          : out STD_LOGIC_VECTOR(7 downto 0)        
    );
    end component;

begin
    --Instance of the module clk_divider 
    U1:clk_divider
        Port map(
        clk=>clk,
        init=>init,
        clk_divided=>clk_divided_signal
        );
    --Instance of the module AN_counter    
    U2:AN_counter
        Port map(
        clk=>clk,
        init=>init,
        clk_divided=>clk_divided_signal,
        AN=>AN
        );

end Behavioral;