----------------------------------------------------------------------------------
-- Company: 
-- Engineer: 
-- 
-- Create Date: 21.01.2025 09:57:57
-- Design Name: 
-- Module Name: Complete_Counter - Behavioral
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

entity complete_counter is
    Port (
        clk             : in  STD_LOGIC;
        init            : in  STD_LOGIC;
        back_counter    : in  STD_LOGIC;
        ce              : in  STD_LOGIC;
        in_signal       : in  STD_LOGIC;
        unit            : out STD_LOGIC_VECTOR (3 downto 0);  -- Salida de unidades
        ten             : out STD_LOGIC_VECTOR (3 downto 0);  -- Salida de decenas
        hundred         : out STD_LOGIC_VECTOR (3 downto 0);  -- Salida de centenas
        thousand        : out STD_LOGIC_VECTOR (3 downto 0);  -- Salida de miles
        ten_thousand    : out STD_LOGIC_VECTOR (3 downto 0); -- Salida de diez miles
        hundred_thousand : out STD_LOGIC_VECTOR (3 downto 0); -- Salida de cien miles
        million     : out STD_LOGIC_VECTOR (3 downto 0);  -- Salida de millones
        ten_million : out STD_LOGIC_VECTOR (3 downto 0);  -- Salida de diez millones
        pg_tm       : out STD_LOGIC                        -- Señal de desbordamiento de 10 millones
    );
end complete_counter;

architecture Behavioral of complete_counter is

    -- Señales de desbordamiento intermedias
    signal pg_units             : STD_LOGIC := '0';
    signal pg_tens              : STD_LOGIC := '0';
    signal pg_hundreds          : STD_LOGIC := '0';
    signal pg_thousands         : STD_LOGIC := '0';
    signal pg_ten_thousands     : STD_LOGIC := '0';
    signal pg_hundred_thousands : STD_LOGIC := '0';
    signal pg_millions          : STD_LOGIC := '0';
    signal back_counter_s       : STD_LOGIC := '0';

    component decade_counter is
        Port (
            clk             : in STD_LOGIC;
            init            : in STD_LOGIC;
            back_counter    : in STD_LOGIC;
            ce              : in STD_LOGIC;
            in_signal       : in STD_LOGIC;
            s_out           : out STD_LOGIC_VECTOR (3 downto 0);
            pg              : out STD_LOGIC
        );
    end component;

begin
    -- UNITS
    U1: decade_counter
        port map (
            clk        => clk,
            ce         => ce,
            init       => init,
            back_counter  => back_counter,
            in_signal  => in_signal,
            s_out      => unit,
            pg         => pg_units
        );

    -- TENS
    U2: decade_counter
        port map (
            clk        => clk,
            ce         => pg_units,
            init       => init,
            back_counter  => back_counter,
            in_signal  => in_signal,
            s_out      => ten,
            pg         => pg_tens
        );

    -- HUNDREDS
    U3: decade_counter
        port map (
            clk        => clk,
            ce         => pg_tens,
            init       => init,
            back_counter  => back_counter,
            in_signal  => in_signal,
            s_out      => hundred,
            pg         => pg_hundreds
        );

    -- THOUSANDS
    U4: decade_counter
        port map (
            clk        => clk,
            ce         => pg_hundreds,
            init       => init,
            back_counter  => back_counter,
            in_signal  => in_signal,
            s_out      => thousand,
            pg         => pg_thousands
        );

    -- TEN THOUSANDS
    U5: decade_counter
        port map (
            clk        => clk,
            ce         => pg_thousands,
            init       => init,
            back_counter  => back_counter,
            in_signal  => in_signal,
            s_out      => ten_thousand,
            pg         => pg_ten_thousands
        );

    -- HUNDRED THOUSANDS
    U6: decade_counter
        port map (
            clk        => clk,
            ce         => pg_ten_thousands,
            init       => init,
            back_counter  => back_counter,
            in_signal  => in_signal,
            s_out      => hundred_thousand,
            pg         => pg_hundred_thousands
        );

    -- MILLIONS
    U7: decade_counter
        port map (
            clk        => clk,
            ce         => pg_hundred_thousands,
            init       => init,
            back_counter  => back_counter,
            in_signal  => in_signal,
            s_out      => million,
            pg         => pg_millions
        );

    -- TEN MILLIONS
    U8: decade_counter
        port map (
            clk        => clk,
            ce         => pg_millions,
            init       => init,
            back_counter  => back_counter,
            in_signal  => in_signal,
            s_out      => ten_million,
            pg         => pg_tm
        );

end Behavioral; 
