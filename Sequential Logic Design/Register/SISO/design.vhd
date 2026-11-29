library IEEE;
use IEEE.std_logic_1164.all;

entity siso is
   port(
      clk: in std_logic;
      rst: in std_logic;
      EN: in std_logic;
      SERIAL_IN: in std_logic;
      SERIAL_OUT: out std_logic
   );
end siso;

architecture Behavioural of siso is
signal REG_DATA: std_logic_vector(3 downto 0):= (others => '0');
begin
   process(clk)
   begin
      if rising_edge(clk) then
         if rst = '1' then
            REG_DATA <= "0000";
         elsif EN = '1' then
            REG_DATA <= REG_DATA(2 downto 0) & SERIAL_IN;
         end if;
      end if;
   end process;
   SERIAL_OUT <= REG_DATA(3);
end Behavioural;

