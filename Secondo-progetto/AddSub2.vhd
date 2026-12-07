library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity AddSub2 is
    generic (n: integer := 8);

    Port (
            clk : in STD_LOGIC;
            C0  : in STD_LOGIC;
            C1  : in STD_LOGIC;
            A   : in STD_LOGIC_VECTOR(n-1 downto 0);
            B   : in STD_LOGIC_VECTOR(n-1 downto 0);
            Ris : out STD_LOGIC_VECTOR(n downto 0)
        );
end AddSub2;

architecture Behavioral of AddSub2 is
    signal RA, RB  : STD_LOGIC_VECTOR(n-1 downto 0) := (others => '0'); -- capire perché others
    signal RC0, RC1: STD_LOGIC;
    signal MXB, LSO: STD_LOGIC_VECTOR(n downto 0);
    signal S, p, g : STD_LOGIC_VECTOR(n downto 0);
    signal carry   : STD_LOGIC_VECTOR(n+1 downto 0);

begin
    process(clk) begin
        if rising_edge(clk) then
            RA  <= A;
            RB  <= B;
            RC0 <= C0;
            RC1 <= C1;
            Ris <= S;
        end if;
    end process;

    LSO <= (RA(n-1) & RA) when RC1 = '0' else (RA & '0');
    MXB <= (RB(n-1) & RB) when RC0 = '0' else not (RB(n-1) & RB);
    p   <= LSO xor MXB;
    g   <= LSO and MXB;

    carry(n+1 downto 1) <= g or (p and carry(n downto 0));
    carry(0) <= RC0;

    S <= p xor carry(n downto 0);

end Behavioral;
