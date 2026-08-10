// 8-bit Prime Number Detector
// Verilog HDL

module prime_number_detector (
    input  wire [7:0] number,
    output reg        is_prime
);

    integer i;
    reg prime_flag;

    always @(*) begin

        prime_flag = 1'b1;

        // Numbers less than 2 are not prime
        if (number < 2) begin
            prime_flag = 1'b0;
        end

        else begin
            // Check divisibility from 2 to number-1
            for (i = 2; i < number; i = i + 1) begin
                if ((number % i) == 0)
                    prime_flag = 1'b0;
            end
        end

        is_prime = prime_flag;

    end

endmodule