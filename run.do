# Aman Kumar | APB SPI simulation
onerror {quit -code 1}
if {![file isdirectory work]} {vlib work}
vlog *.v
foreach bench {APB_Slave_Interface_tb Boud_Rate_Generator_tb Slave_Select_generator_tb SPI_Shifter_tb SPI_Top_Block_tb} {
    echo "Running $bench"
    vsim -onfinish stop work.$bench
    run -all
    quit -sim
}
quit -code 0
