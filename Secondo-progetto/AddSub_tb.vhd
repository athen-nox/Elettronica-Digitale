library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.STD_LOGIC_Arith.ALL;


entity AddSub_tb is
    generic (n: integer := 8);
end AddSub_tb;


architecture Behavioral of AddSub_tb  is
    -- constant n : integer := 8; -- per non mettere il generic nella entity che a quanto pare non si fa
    constant T : time    := 10 ns; -- Dopo aver settato il constraint a 5ns e aver verificato che viene rispettato, si puo anche mettere a 5ns (ok bro non so che vuol dire)

    component AddSub2
        -- generic (n: integer:=0); -- per non mettere il generic nella entity che a quanto pare non si fa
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
    signal A      : STD_LOGIC_VECTOR(n-1 downto 0) := (others => '0'); -- capire perché others
    signal B      : STD_LOGIC_VECTOR(n-1 downto 0) := (others => '0'); -- capire perché others
    signal Ris    : STD_LOGIC_VECTOR(n downto 0);


begin
    myCirc : AddSub2
        -- generic map (n); -- per non mettere il generic nella entity che a quanto pare non si fa
        port map (clk, C0, C1, A, B, Ris);

    process
    begin
        wait for T/2;
        clk <= not clk;
    end process;

-- Global reset (GSR sotto glbl): quando il circuito viene realizzato fisicamente, e viene attivato, bisogna portare ad '1' il GRes per un tempo fissato di 100ns: tutti i registri vengono azzerati. /(°o°)\
-- con il nostro tempo di clock accade che il Gres finisce durante un fronte di discesa del clock, quindi ci va bene. ma non sempre succede cosi, dobbiamo renderlo deterministico.

-- wait for 100ns;
-- wait until falling_edge(clk);
-- wait for T/2 - 2ns;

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
