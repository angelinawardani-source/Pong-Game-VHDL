
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity VGAController is
    Port (
        clock : in std_logic;

        centerButton : in std_logic;
        upButton : in std_logic;
        leftButton : in std_logic;
        rightButton : in std_logic;
        downButton : in std_logic;

        difficultyControl : in std_logic_vector(1 downto 0);
        gameMode : in std_logic;

        hSync, vSync : out std_logic;

        VGARed : out std_logic_vector(3 downto 0);
        VGAGreen : out std_logic_vector(3 downto 0);
        VGABlue : out std_logic_vector(3 downto 0)
    );
end VGAController;

architecture Behavioral of VGAController is

    component ClockDivider is
        Port (
            clockIn : in std_logic;
            clockOut : out std_logic
        );
    end component;

    component Sync is
        Port (
            clock : in std_logic;

            left : in std_logic;
            right : in std_logic;
            up : in std_logic;
            down : in std_logic;
            start : in std_logic;

            difficultyControl : in std_logic_vector(1 downto 0);
            gameMode : in std_logic;

            hSync, vSync : out std_logic;

            r, g, b : out std_logic_vector(3 downto 0)
        );
    end component;

    signal VGAClock : std_logic;

begin

    Component1 : ClockDivider
        port map (
            clockIn => clock,
            clockOut => VGAClock
        );

    Component2 : Sync
        port map (
            clock => VGAClock,

            left => leftButton,
            right => rightButton,
            up => upButton,
            down => downButton,
            start => centerButton,

            difficultyControl => difficultyControl,
            gameMode => gameMode,

            hSync => hSync,
            vSync => vSync,

            r => VGARed,
            g => VGAGreen,
            b => VGABlue
        );

end Behavioral;
