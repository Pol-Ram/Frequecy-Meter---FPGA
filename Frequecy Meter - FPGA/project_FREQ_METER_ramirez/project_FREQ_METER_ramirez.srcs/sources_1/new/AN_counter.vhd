----------------------------------------------------------------------------------
-- Company: 
-- Engineer: 
-- 
-- Create Date: 17.01.2025 03:00:56
-- Design Name: 
-- Module Name: AN_counter - Behavioral
-- Project Name: 
-- Target Devices: 
-- Tool Versions: 
-- Description: 
----------------------------------------------------------------------------------


library IEEE;
use IEEE.STD_LOGIC_1164.ALL;


--entity of the module: AN_counter
entity AN_counter is
    Port ( clk   : in STD_LOGIC;
           init  : in STD_LOGIC;
           clk_divided : in STD_LOGIC;
           AN : out STD_LOGIC_VECTOR(7 downto 0));
end AN_counter;

--entity of the module: AN_counter
architecture Behavioral of AN_counter is
    signal AN_s : STD_LOGIC_VECTOR (7 downto 0);


begin

    process(clk, init)
    begin
        if init = '1' then               --If reset is press
            AN_s <= "11111110";           --Then AN_s return to the initial state
        elsif rising_edge(clk) then       --Else if there's a rising_edge in the clock
            if clk_divided = '1' then     --And if the clock divided is in 1
                if AN_s = "01111111" then   --If AN_s is in 01111111
                    AN_s <= "11111110";     --Then return to 11111110
                else                        --Else
                    AN_s <= AN_s(6 downto 0) & '1';  -- Shift TO THE LEFT by taking the 7 MSE bits and concatenating a 1 in the right
                end if;
            end if; 
        end if;
    end process;
   
    AN <= AN_s; --Connection of the intermediante signal AN_s with the output AN

end Behavioral;