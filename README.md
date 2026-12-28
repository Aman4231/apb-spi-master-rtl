# APB SPI master | Verilog RTL

Project maintained by [Aman Kumar](https://github.com/Aman4231).

The [top-level module](TOP_SPI_Block.v) connects the APB register interface to a programmable SPI master. The design supports four clock modes and both bit orders.

| Block | Responsibility |
| --- | --- |
| [APB slave](APB_Slave_Interface.v) | Register access, status flags and transfer requests |
| [Baud-rate generator](Baud_Rate_Generator.v) | Serial clock division and sampling strobes |
| [Slave-select generator](Slave_Select_Generator.v) | Transfer timing and chip select |
| [SPI shifter](SPI_Shifter.v) | Serial transmit and receive data paths |

## Simulation

From the repository root, with ModelSim on your path, run

```sh
vsim -c -do run.do
```

The [script](run.do) runs four block-level benches followed by the [integrated testbench](SPI_Top_Block_tb.v). All five reached `$finish` with zero errors or warnings in ModelSim 2020.1. These are smoke tests. Check the waveforms for functional behavior.

This version corrects wrapper port names and the address, data and clock-divisor widths. See the [design notes](README.original.md) and [companion UVM repository](https://github.com/Aman4231/apb-spi-master-uvm).


## Protocol checks

The [companion UVM regression](https://github.com/Aman4231/apb-spi-master-uvm/blob/main/RESULTS.md) checks 40 full-duplex transfers across all four modes and both bit orders. The shifter preloads MOSI for CPHA zero and launches subsequent bits opposite the sampling edge. Successful data-register writes trigger transfers independently of the byte value. The receive flag tracks completion, including a zero byte.

The five ModelSim benches exercise module loading and simulation. The UVM checks cover the transfer path at a single baud setting. Separate status, interrupt, low-power and error-path tests are still needed.
