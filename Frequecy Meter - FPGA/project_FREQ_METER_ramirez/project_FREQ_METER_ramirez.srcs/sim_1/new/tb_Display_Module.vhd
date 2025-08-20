library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.STD_LOGIC_ARITH.ALL;
use IEEE.STD_LOGIC_UNSIGNED.ALL;

entity tb_Display_Module is
-- No ports for a testbench
end tb_Display_Module;

architecture Behavioral of tb_Display_Module is

    -- Component declaration for the Unit Under Test (UUT)
    component Display_Module
        Port (
            clk       : in STD_LOGIC;
            init      : in STD_LOGIC;
            C1        : in STD_LOGIC_VECTOR (3 downto 0);
            C2        : in STD_LOGIC_VECTOR (3 downto 0);
            C3        : in STD_LOGIC_VECTOR (3 downto 0);
            C4        : in STD_LOGIC_VECTOR (3 downto 0);
            C5        : in STD_LOGIC_VECTOR (3 downto 0);
            C6        : in STD_LOGIC_VECTOR (3 downto 0);
            C7        : in STD_LOGIC_VECTOR (3 downto 0);
            C8        : in STD_LOGIC_VECTOR (3 downto 0);            

            BCD       : out STD_LOGIC_VECTOR (6 downto 0);
            AN        : out STD_LOGIC_VECTOR (7 downto 0)
        );
    end component;

    -- Signals to connect to UUT
    signal clk       : STD_LOGIC := '0';
    signal init      : STD_LOGIC := '0';
    signal C1        : STD_LOGIC_VECTOR (3 downto 0) := (others => '0');
    signal C2        : STD_LOGIC_VECTOR (3 downto 0) := (others => '0');
    signal C3        : STD_LOGIC_VECTOR (3 downto 0) := (others => '0');
    signal C4        : STD_LOGIC_VECTOR (3 downto 0) := (others => '0');
    signal C5        : STD_LOGIC_VECTOR (3 downto 0) := (others => '0');
    signal C6        : STD_LOGIC_VECTOR (3 downto 0) := (others => '0');
    signal C7        : STD_LOGIC_VECTOR (3 downto 0) := (others => '0');
    signal C8        : STD_LOGIC_VECTOR (3 downto 0) := (others => '0');
    
    signal BCD       : STD_LOGIC_VECTOR (6 downto 0);
    signal AN        : STD_LOGIC_VECTOR (7 downto 0);

    -- Clock period definition
    constant clk_period : time := 10 ns;

begin

    -- Instantiate the Unit Under Test (UUT)
    uut: Display_Module
        Port map (
            clk       => clk,
            init      => init,
            C1        => C1,
            C2        => C2,
            C3        => C3,
            C4        => C4,
            C5        => C5,
            C6        => C6,
            C7        => C7,
            C8        => C8,
                        
            BCD       => BCD,
            AN        => AN
        );

    -- Clock process definitions
    clk_process : process
    begin
        while true loop
            clk <= '0';
            wait for clk_period/2;
            clk <= '1';
            wait for clk_period/2;
        end loop;
        wait;
    end process;

    -- Stimulus process
    stimulus_process : process
    begin
        -- Reset the system
        init <= '1';
        wait for 20 ns;
        init <= '0';

        -- Apply test vectors
        C1       <= "0000";  -- 0
        C2       <= "0001";  -- 1
        C3       <= "0010";  -- 2
        C4       <= "0011";  -- 3
        C5       <= "0100";  -- 4
        C6       <= "0101";  -- 5
        C7       <= "0110";  -- 6
        C8       <= "0111";  -- 7
        wait for 10 ms;


        -- Apply test vectors
        C1       <= "0111";  -- 7
        C2       <= "0111";  -- 7
        C3       <= "1000";  -- 8
        C4       <= "1001";  -- 9
        C5       <= "0111";  -- 7
        C6       <= "0111";  -- 7
        C7       <= "0111";  -- 7
        C8       <= "0111";  -- 7
        wait for 10 ms;
        
        


        -- Apply test vectors
        C1       <= "0010";  -- 2
        C2       <= "0010";  -- 2
        C3       <= "0011";  -- 3
        C4       <= "0101";  -- 5
        C5       <= "0101";  -- 5
        C6       <= "0000";  -- 0
        C7       <= "0001";  -- 1
        C8       <= "0000";  -- 0
        wait for 10 ms;
        
        wait;
    end process;

end Behavioral;

