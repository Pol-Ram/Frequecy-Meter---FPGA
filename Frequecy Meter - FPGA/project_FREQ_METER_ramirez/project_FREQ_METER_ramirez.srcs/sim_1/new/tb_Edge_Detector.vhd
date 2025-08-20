library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity tb_edge_detector is
    -- El testbench no tiene puertos
end tb_edge_detector;

architecture Behavioral of tb_edge_detector is
    -- Declaración de señales para conectar al DUT
    signal clk       : STD_LOGIC := '0';
    signal in_signal : STD_LOGIC := '0';
    signal out_edge  : STD_LOGIC;

    -- Constante para el período del reloj
    constant CLK_PERIOD : time := 10 ns; -- Período del reloj de 10 ns
    constant IN_sig_period : time := 8 ms;
begin

    -- Instancia del módulo bajo prueba (DUT)
    uut: entity work.edge_detector
        port map (
            clk       => clk,
            in_signal => in_signal,
            out_edge  => out_edge
        );

    -- Generador de reloj
    clk_process: process
    begin
        while true loop
            clk <= '0';
            wait for CLK_PERIOD / 2;
            clk <= '1';
            wait for CLK_PERIOD / 2;
        end loop;
    end process;


    -- Estímulos de prueba
    stim_proc: process
    begin
        in_signal <= '1';
        wait for IN_sig_period/2;
        in_signal <= '0';
        wait for IN_sig_period/2;

    end process;

end Behavioral;
