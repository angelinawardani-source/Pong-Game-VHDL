library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity tb_VGAController is
end tb_VGAController;

architecture Simulation of tb_VGAController is

    -- Sinyal input
    signal clock : std_logic := '0';

    signal centerButton : std_logic := '0';
    signal upButton : std_logic := '0';
    signal leftButton : std_logic := '0';
    signal rightButton : std_logic := '0';
    signal downButton : std_logic := '0';

    signal difficultyControl : std_logic_vector(1 downto 0) := "00";
    signal gameMode : std_logic := '0';

    -- Sinyal output
    signal hSync : std_logic;
    signal vSync : std_logic;

    signal VGARed : std_logic_vector(3 downto 0);
    signal VGAGreen : std_logic_vector(3 downto 0);
    signal VGABlue : std_logic_vector(3 downto 0);

begin

    -- Menghubungkan testbench dengan VGAController
    UUT : entity work.VGAController
        port map (
            clock => clock,

            centerButton => centerButton,
            upButton => upButton,
            leftButton => leftButton,
            rightButton => rightButton,
            downButton => downButton,

            difficultyControl => difficultyControl,
            gameMode => gameMode,

            hSync => hSync,
            vSync => vSync,

            VGARed => VGARed,
            VGAGreen => VGAGreen,
            VGABlue => VGABlue
        );

    -- Membuat clock 100 MHz (periode 10 ns)
    clock_process : process
    begin
        clock <= '0';
        wait for 5 ns;
        clock <= '1';
        wait for 5 ns;
    end process;

    -- Memberikan stimulus input permainan
    stimulus_process : process
    begin

        -- Kondisi awal
        wait for 100 ns;

        -- Menekan tombol mulai
        centerButton <= '1';
        wait for 1 ms;
        centerButton <= '0';

        -- Menggerakkan paddle Player 1 ke kiri
        leftButton <= '1';
        wait for 1 ms;
        leftButton <= '0';

        -- Menggerakkan paddle Player 1 ke kanan
        rightButton <= '1';
        wait for 1 ms;
        rightButton <= '0';

        -- Mengubah tingkat kesulitan
        difficultyControl <= "01";
        wait for 1 ms;

        difficultyControl <= "10";
        wait for 1 ms;

        -- Mengubah ke Mode 2 (dua pemain)
        gameMode <= '1';
        wait for 1 ms;

        -- Menggerakkan paddle Player 2 ke kiri
        upButton <= '1';
        wait for 1 ms;
        upButton <= '0';

        -- Menggerakkan paddle Player 2 ke kanan
        downButton <= '1';
        wait for 1 ms;
        downButton <= '0';

        -- Kembali ke Mode 1 (melawan AI)
        gameMode <= '0';

        wait;
    end process;

end Simulation;
