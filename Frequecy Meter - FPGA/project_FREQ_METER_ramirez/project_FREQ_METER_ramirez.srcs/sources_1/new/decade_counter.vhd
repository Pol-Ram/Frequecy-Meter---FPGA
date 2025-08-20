----------------------------------------------------------------------------------
-- Company: 
-- Engineer: 
-- 
-- Create Date: 14.01.2025 13:46:43
-- Design Name: 
-- Module Name: decade_counter - Behavioral
-- Project Name: 
-- Target Devices: 
-- Tool Versions: 
-- Description: 
----------------------------------------------------------------------------------
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;

entity decade_counter is
    Port ( clk               : in STD_LOGIC;
           init              : in STD_LOGIC;
           back_counter      : in STD_LOGIC;
           in_signal         : in STD_LOGIC;
           ce                : in STD_LOGIC;
           s_out             : out STD_LOGIC_VECTOR (3 downto 0);
           pg                : out STD_LOGIC);
end decade_counter;

architecture Behavioral of decade_counter is

signal s_out_s        : unsigned (3 downto 0);


begin
s_out <= std_logic_vector(s_out_s);
--pg <= '1' when (ce = '1' and s_out_s = "1001") else '0';
pg <= '1' when (ce = '1' and s_out_s = "1001" and in_signal = '1') else '0';

process (clk, init)
begin

if init = '1' or back_counter = '1' then
    s_out_s <= "0000";
elsif rising_edge(clk) then
    if ce = '0' then
        s_out_s <= s_out_s;
    else
        if in_signal = '1' then
            if s_out_s = "1001" then
                s_out_s <= "0000";
            else
                s_out_s <= s_out_s + 1;
            end if;
        else
            s_out_s <= s_out_s;
        end if;
     end if;
    
end if;
end process;


end Behavioral;