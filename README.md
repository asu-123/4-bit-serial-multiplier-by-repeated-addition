# 4-bit-serial-multiplier-by-repeated-addition
a verilog hdl design of which can multiply two  4 bit unsigned value using repeated addition method


📌 Overview
This project implements a 4-bit Serial Multiplier in Verilog using the Repeated Addition algorithm.
Instead of using a combinational multiplier, this design multiplies two 4-bit numbers by:
Repeatedly adding the multiplicand
Decrementing a counter (multiplier)
Accumulating the result over multiple clock cycles
This approach is area-efficient since it uses a single adder and register.

🎯 Design Objective
To design a synthesizable 4-bit sequential multiplier that:
Accepts two 4-bit inputs: A (multiplicand) and B (multiplier)
Produces an 8-bit product
Uses repeated addition
Completes operation in multiple clock cycles
Generates a done signal when multiplication finishes

🏗 Architecture
The design consists of the following main blocks:

1️⃣ Adder
Performs addition of:
Current product
Extended multiplicand (A_ext)
Purely combinational

2️⃣ Product Register
Stores intermediate and final result
Updated every clock cycle
Enabled until multiplication completes

3️⃣ Counter (Multiplier Register)
Loaded with multiplier value B
Decrements every clock cycle
When counter reaches zero → multiplication complete
