@echo off
if not exist build mkdir build

echo === self-checking test ===
iverilog -o build/test.vvp rtl/alu8.v tb/tb_alu8.v
if errorlevel 1 exit /b 1
vvp build/test.vvp

echo === waveform run ===
iverilog -o build/wave.vvp rtl/alu8.v tb/tb_alu8_wave.v
if errorlevel 1 exit /b 1
vvp build/wave.vvp