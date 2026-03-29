# FIR_FIlter_Design
Here are the different implementations to make an FIR filter. They are the serial implementation, the parallel implementation (transpose direct form), and Vivado's FIR Compiler IP core. The purpose of these implementation are to design a low-pass filter where the requirements are 20th order, 1.25MHz passband, and set at a 5MHz clock rate. Using MATLAB to generate the filter coefficients that fulfill these requirements, are then used during these implementation. The testbench is also provided to observe how each design work when it receives an input of 500kHz and 1.6MHz sine wave using a DDS compiler found in Vivado's IP integrator.
# Version
Vivado 2023.1
