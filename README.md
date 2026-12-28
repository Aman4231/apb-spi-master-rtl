# APB SPI master | Verilog RTL

[Aman Kumar](https://github.com/Aman4231) · RTL design and verification

The [top-level module](TOP_SPI_Block.v) connects the APB register interface to a programmable SPI master. The design supports four clock modes and both bit orders.

| Block | Responsibility |
| --- | --- |
| [APB slave](APB_Slave_Interface.v) | Register access, status flags and transfer requests |
| [Baud-rate generator](Baud_Rate_Generator.v) | Serial clock division and sampling strobes |
| [Slave-select generator](Slave_Select_Generator.v) | Transfer timing and chip select |
| [SPI shifter](SPI_Shifter.v) | Serial transmit and receive data paths |

## Testbenches

The four block-level testbenches exercise the APB slave, baud-rate generator, slave-select generator and shifter. The [integration testbench](SPI_Top_Block_tb.v) connects the blocks through the SPI master wrapper.

[Companion SystemVerilog UVM environment](https://github.com/Aman4231/apb-spi-master-uvm)

## Integration note

This repository preserves the original HDL. The top-level testbench uses unsuffixed port names, while the SPI wrapper declares several ports with `_i` or `_o` suffixes. The wrapper also declares a scalar address where the APB interface expects three bits. These connections need to be reconciled before running the integrated simulation.
