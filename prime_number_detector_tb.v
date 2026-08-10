// Testbench for 8-bit Prime Number Detector

`timescale 1ns/1ps

module prime_number_detector_tb;

    reg [7:0] number;
    wire is_prime;

    // Instantiate Prime Number Detector
    prime_number_detector uut (
        .number(number),
        .is_prime(is_prime)
    );

    // Generate waveform
    initial begin
        $dumpfile("prime_number.vcd");
        $dumpvars(0, prime_number_detector_tb);
    end

    // Test sequence
    initial begin

        // Test 0
        number = 0;
        #10;

        // Test 1
        number = 1;
        #10;

        // Test 2 - Prime
        number = 2;
        #10;

        // Test 3 - Prime
        number = 3;
        #10;

        // Test 4 - Not Prime
        number = 4;
        #10;

        // Test 5 - Prime
        number = 5;
        #10;

        // Test 7 - Prime
        number = 7;
        #10;

        // Test 8 - Not Prime
        number = 8;
        #10;

        // Test 11 - Prime
        number = 11;
        #10;

        // Test 12 - Not Prime
        number = 12;
        #10;

        // Test 13 - Prime
        number = 13;
        #10;

        // Test 15 - Not Prime
        number = 15;
        #10;

        // Test 17 - Prime
        number = 17;
        #10;

        $finish;

    end

    // Display result
    initial begin
        $monitor(
            "Time=%0t | Number=%d | Prime=%b",
            $time,
            number,
            is_prime
        );
    end

endmodule