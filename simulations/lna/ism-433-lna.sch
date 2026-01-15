<Qucs Schematic 24.3.0>
<Properties>
  <View=-100,-100,1200,900,1,0,0>
  <Grid=10,10,1>
  <DataSet=ism-433-lna.dat>
  <DataDisplay=ism-433-lna.dpl>
  <OpenDisplay=1>
  <Script=ism-433-lna.m>
  <RunScript=0>
  <showFrame=0>
  <FrameText0=Title: 433 MHz Low-Noise Amplifier>
  <FrameText1=Author: Brad Barroso>
  <FrameText2=Date: 2026-04-01>
  <FrameText3=Rev: 1.2>
</Properties>
<Symbol>
</Symbol>
<Components>
  <.SP SP1 1 80 500 0 67 0 0 "lin" 1 "100MHz" 1 "1GHz" 1 "901" 1 "no" 0 "1" 0 "2" 0 "no" 0 "no" 0>
  <Pac P1 1 120 300 -26 18 0 0 "1" 1 "50 Ohm" 1 "0 dBm" 0 "433 MHz" 0 "26.85" 0 "SUBCLICK" 0>
  <Pac P2 1 780 300 -26 18 0 0 "2" 1 "50 Ohm" 1 "0 dBm" 0 "433 MHz" 0 "26.85" 0 "SUBCLICK" 0>
  <GND * 1 120 340 0 0 0 0>
  <GND * 1 780 340 0 0 0 0>

  <!-- Input Matching Network (L-Network) -->
  <L L1 1 200 200 -26 10 0 0 "18nH" 1 "" 0 "0" 0>
  <C C1 1 250 280 17 -26 0 1 "3.3pF" 1 "" 0 "neutral" 0>
  <GND * 1 250 320 0 0 0 0>

  <!-- DC Bias Network -->
  <R R_bias1 1 350 120 -26 -47 0 0 "10k" 1 "26.85" 0 "0" 0 "0" 0>
  <R R_bias2 1 350 360 -26 15 0 1 "2.2k" 1 "26.85" 0 "0" 0 "0" 0>
  <C C_bypass 1 350 420 17 -26 0 1 "100pF" 1 "" 0 "neutral" 0>
  <GND * 1 350 460 0 0 0 0>
  <Vdc VCC 1 350 70 -26 -56 0 0 "3.3V" 1>

  <!-- BFP740 Transistor (low-noise SiGe HBT) -->
  <.Model BFP740_Model 1 400 500 0 0 0 0 "NPN" 1 "BFP740" 1>
  <BJT_SPICE Q1 1 400 250 -26 34 0 0 "npn" 1 "BFP740_Model" 1>

  <!-- DC Blocking + Output Match -->
  <C C_dc_in 1 280 200 -26 -14 0 0 "100pF" 1 "" 0 "neutral" 0>
  <C C_dc_out 1 520 200 -26 -14 0 0 "100pF" 1 "" 0 "neutral" 0>

  <!-- Collector Load -->
  <R R_coll 1 460 120 -26 -47 0 0 "330" 1 "26.85" 0 "0" 0 "0" 0>
  <L L_choke 1 460 70 -26 10 0 0 "100nH" 1 "" 0 "0" 0>

  <!-- Output Matching Network -->
  <L L2 1 600 200 -26 10 0 0 "12nH" 1 "" 0 "0" 0>
  <C C2 1 680 280 17 -26 0 1 "4.7pF" 1 "" 0 "neutral" 0>
  <GND * 1 680 320 0 0 0 0>

  <!-- Stability Resistor -->
  <R R_stab 1 700 200 -26 -14 0 0 "10" 1 "26.85" 0 "0" 0 "0" 0>

  <!-- Noise simulation -->
  <.NOISE NOISE1 1 80 600 0 67 0 0 "lin" 1 "100MHz" 1 "1GHz" 1 "901" 1>
</Components>
<Wires>
  <120 200 160 200 "" 0 0 0 "">
  <230 200 250 200 "" 0 0 0 "">
  <250 200 280 200 "" 0 0 0 "">
  <310 200 400 200 "" 0 0 0 "">
  <400 200 400 250 "" 0 0 0 "">
  <400 280 400 360 "" 0 0 0 "">
  <400 120 460 120 "" 0 0 0 "">
  <460 200 520 200 "" 0 0 0 "">
  <550 200 600 200 "" 0 0 0 "">
  <630 200 680 200 "" 0 0 0 "">
  <680 200 700 200 "" 0 0 0 "">
  <730 200 780 200 "" 0 0 0 "">
  <350 120 400 120 "" 0 0 0 "">
  <350 340 400 340 "" 0 0 0 "">
  <400 340 400 360 "" 0 0 0 "">
</Wires>
<Diagrams>
  <Rect 100 700 500 300 3 #c0c0c0 1 00 1 1e+08 1 1e+09 1 -50 10 30 1 -1 0.5 1 315 0 225 "Frequency (Hz)" "S-Parameters (dB)" "" "">
    <"S[2,1]" #0000ff 2 3 0 0 0>
    <"S[1,1]" #ff0000 2 3 0 0 0>
    <"S[2,2]" #00aa00 2 3 0 0 0>
    <"S[1,2]" #ff00ff 2 3 0 0 0>
  </Rect>
  <Smith 650 700 300 300 3 #c0c0c0 1 00 1 0 1 1 1 0 4 1 315 0 225 "" "" "" "">
    <"S[1,1]" #0000ff 2 3 0 0 0>
    <"S[2,2]" #ff0000 2 3 0 0 0>
  </Smith>
</Diagrams>
<Paintings>
  <Text 80 30 12 #000000 0 "433 MHz Low-Noise Amplifier\nBFP740 SiGe HBT\nDesign target: NF < 1.5dB, Gain > 14dB\nVCC = 3.3V, IC = 12mA">
</Paintings>
