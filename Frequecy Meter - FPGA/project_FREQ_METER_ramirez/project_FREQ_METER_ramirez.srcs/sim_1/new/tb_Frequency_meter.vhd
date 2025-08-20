library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.STD_LOGIC_UNSIGNED.ALL;

entity tb_Frequency_meter is
end tb_Frequency_meter;

architecture Behavioral of tb_Frequency_meter is

    -- Component declaration for the Unit Under Test (UUT)
    component Frequency_meter
        Port (
            clk                 : in  STD_LOGIC;
            init                : in  STD_LOGIC;
            in_signal           : in  STD_LOGIC;
            
            BCD                 : out STD_LOGIC_VECTOR (6 downto 0);
            AN                  : out STD_LOGIC_VECTOR (7 downto 0);
            pg_tm               : out STD_LOGIC
        );
    end component;

    -- Signals to connect to UUT
    signal clk                 : STD_LOGIC := '0';
    signal init                : STD_LOGIC := '0';
    signal in_signal           : STD_LOGIC := '0';

    signal BCD                 : STD_LOGIC_VECTOR (6 downto 0);
    signal AN                  : STD_LOGIC_VECTOR (7 downto 0);
    signal pg_tm               : STD_LOGIC;

    -- Clock generation process
    constant clk_period : time := 10 ns;
    constant in_sig_period : time := 8.54 ms;
    constant in_sig_period2 : time := 22.2 ms;
    constant in_sig_period3 : time := 1.11 ms;
    
    constant rep1 : integer := 117;
    constant rep2 : integer := 45*3;
    constant rep3 : integer := 899;

    
begin

    -- Instantiate the Unit Under Test (UUT)
    uut: Frequency_meter
        Port map (
            clk => clk,
            init => init,
            in_signal => in_signal,

            BCD => BCD,
            AN  => AN,
            pg_tm => pg_tm
        );

    -- Clock process definitions
    clk_process : process
    begin
        clk <= '0';
        wait for clk_period / 2;
        clk <= '1';
        wait for clk_period / 2;
    end process;



    in_signal_process : process
    begin
  
        for i in 0 to rep1 loop
            in_signal<='1';
            wait for in_sig_period / 2;
            in_signal<='0';
            wait for in_sig_period / 2;
        end loop;
        
        wait for 20ms;

        for i in 0 to rep2 loop
            in_signal<='1';
            wait for in_sig_period2 / 2;
            in_signal<='0';
            wait for in_sig_period2 / 2;
        end loop;

        wait for 17ms;

        for i in 0 to rep2 loop
            in_signal<='1';
            wait for in_sig_period2 / 2;
            in_signal<='0';
            wait for in_sig_period2 / 2;
        end loop;    

        for i in 0 to rep2 loop
            in_signal<='1';
            wait for in_sig_period2 / 2;
            in_signal<='0';
            wait for in_sig_period2 / 2;
        end loop; 
                
        
        wait for 17ms;

        for i in 0 to rep3 loop
            in_signal<='1';
            wait for in_sig_period3 / 2;
            in_signal<='0';
            wait for in_sig_period3 / 2;
        end loop;               
        wait;
        
                   
        wait;
        
        
    end process;
    
        
       
    -- Stimulus process
    stimulus_process : process
    begin
        -- Initialize inputs
        init <= '1';
        wait for 20 ns;
        init <= '0';

        -- Add further stimulus as needed
        wait;
    end process;

end Behavioral;
