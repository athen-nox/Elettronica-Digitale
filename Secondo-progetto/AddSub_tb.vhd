library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.STD_LOGIC_Arith.ALL;


entity AddSub_tb is
    generic (n: integer := 8);
end AddSub_tb;


architecture Behavioral of AddSub_tb  is
    constant T : time    := 10 ns;

    component AddSub2
            Port (
                clk    : in STD_LOGIC;
                C0, C1 : in STD_LOGIC;
                A      : in STD_LOGIC_VECTOR(n-1 downto 0);
                B      : in STD_LOGIC_VECTOR(n-1 downto 0);
                Ris    : out STD_LOGIC_VECTOR(n downto 0)
            );
    end component;

    signal clk    : STD_LOGIC := '0';
    signal C0, C1 : STD_LOGIC := '0';
    signal A      : STD_LOGIC_VECTOR(n-1 downto 0);
    signal B      : STD_LOGIC_VECTOR(n-1 downto 0);
    signal Ris    : STD_LOGIC_VECTOR(n downto 0);


begin
    myCirc : AddSub2
        port map (clk, C0, C1, A, B, Ris);

    process
    begin
        wait for T/2;
        clk <= not clk;
    end process;

    process
    begin
        wait for 100 ns;
        wait until falling_edge(clk);
        wait for T/2 - 2 ns;

        C0 <= '0';
        C1 <= '0';
        for i in -2**(n-1) to 2**(n-1)-1 loop
            A <= conv_std_logic_vector(i, n);
            for j in -2**(n-1) to 2**(n-1)-1 loop
                B <= conv_std_logic_vector(j, n);
                wait for T;
            end loop;
        end loop;

        C0 <= '1';
        C1 <= '0';
        for i in -2**(n-1) to 2**(n-1)-1 loop
            A <= conv_std_logic_vector(i, n);
            for j in -2**(n-1) to 2**(n-1)-1 loop
                B <= conv_std_logic_vector(j, n);
                wait for T;
            end loop;
        end loop;

        C0 <= '0';
        C1 <= '1';
        for i in -2**(n-1) to 2**(n-1)-1 loop
            A <= conv_std_logic_vector(i, n);
            for j in -2**(n-1) to 2**(n-1)-1 loop
                B <= conv_std_logic_vector(j, n);
                wait for T;
            end loop;
        end loop;


        C0 <= '1';
        C1 <= '1';
        for i in -2**(n-1) to 2**(n-1)-1 loop
            A <= conv_std_logic_vector(i, n);
            for j in -2**(n-1) to 2**(n-1)-1 loop
                B <= conv_std_logic_vector(j, n);
                wait for T;
            end loop;
        end loop;
    end process;


end Behavioral;
