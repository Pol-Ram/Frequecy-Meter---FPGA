library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity tb_Generator_1Hz is
-- El testbench no tiene puertos.
end tb_Generator_1Hz;

architecture Behavioral of tb_Generator_1Hz is
    -- Señales para conectar al módulo bajo prueba (DUT)
    signal clk   : STD_LOGIC := '0';
    signal init  : STD_LOGIC := '0';
    signal CE    : STD_LOGIC;

    -- Constantes para la simulación
    constant CLK_PERIOD : time := 10 ns; -- Período del reloj (100 MHz)
begin

    -- Instancia del módulo bajo prueba (DUT)
    uut: entity work.Generator_1Hz
        port map (
            clk  => clk,
            init => init,
            CE   => CE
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

    -- Proceso de prueba
    stim_proc: process
    begin
        -- Reset inicial
        init <= '1';
        wait for 20 ns;
        init <= '0';


        -- Finalizar simulación
        wait;
    end process;

end Behavioral;
