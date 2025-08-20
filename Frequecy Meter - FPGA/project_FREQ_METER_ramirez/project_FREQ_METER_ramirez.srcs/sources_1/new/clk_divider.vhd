----------------------------------------------------------------------------------
-- Company: 
-- Engineer: 
-- 
-- Create Date: 17.01.2025 02:58:52
-- Design Name: 
-- Module Name: clk_divider - Behavioral
-- Project Name: 
-- Target Devices: 
-- Tool Versions: 
-- Description: 
----------------------------------------------------------------------------------
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;

--entity of the module: clk_divider
entity clk_divider is
    Port ( clk         : in STD_LOGIC;
           init        : in STD_LOGIC;
           clk_divided : out STD_LOGIC);
end clk_divider;

architecture Behavioral of clk_divider is
--Intermediate signal of the counter
signal sout_s : UNSIGNED(16 downto 0) := "00000000000000000"; -- Contador interno

begin
    process(clk, init)
    begin
        if init = '1' then
            sout_s <= "00000000000000000";       --Reboot of the counter
        elsif rising_edge(clk) then              --Every risign edge clock
            if sout_s = "11000011010100000" then --If the counter sout_s arrives to 100.000,00
                sout_s <= "00000000000000000";   --Then the counter reboot to 0
            else
                sout_s <= sout_s + 1;            -- Else, the counter increases
            end if;
        end if;
    end process;
    --When the counter is 0, then the clk_divided is 1 for one cycle
    clk_divided <= '1' when sout_s = "00000000000000000" else '0';
end Behavioral;