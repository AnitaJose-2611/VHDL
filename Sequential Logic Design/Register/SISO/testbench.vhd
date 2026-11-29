library IEEE;
use IEEE.std_logic_1164.aLL;

entity tb_siso is 
end tb_siso;

architecture Simulation of tb_siso is
   signal clk: std_logic:= '0';
   signal rst: std_logic:= '0';
   signal EN: std_logic:= '0';
   signal SERIAL_IN: std_logic:= '0';
   signal SERIAL_OUT: std_logic;
begin
   DUT: entity work.siso 
      port map(
         clk => clk,
         rst => rst,
         EN => EN,
         SERIAL_IN => SERIAL_IN,
         SERIAL_OUT => SERIAL_OUT
      );
   clk <= not clk after 5 ns;
   stimulus: process
   begin
      rst <= '1';
      wait for 10 ns;
      rst <= '0';
      EN <= '1';
      SERIAL_IN <= '1';
      wait for 10 ns;
      SERIAL_IN <= '0';
      wait for 10 ns;
      EN <= '0';
      SERIAL_IN <= '1';
      wait for 10 ns;
      EN <= '1';
      SERIAL_IN <= '1';
      wait for 10 ns;
      RST <= '1';
      wait for 10 ns;
      RST <= '0';
      EN  <= '1';
      SERIAL_IN <= '1';
      wait for 10 ns;

      wait;
   end process;
end Simulation;
