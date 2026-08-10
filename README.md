# 🔢 8-Bit Prime Number Detector Using Verilog HDL

## 📌 Project Description

This project implements an **8-bit Prime Number Detector** using Verilog HDL.

The circuit accepts an 8-bit unsigned number as input and determines whether the number is a prime number.

The output `is_prime` is:

```text
1 → Prime Number
0 → Not a Prime Number
```

---

## 🎯 Objectives

The objectives of this project are:

- Understand prime numbers.
- Design a prime number detector using Verilog HDL.
- Check whether an input number is prime.
- Implement combinational logic.
- Create a Verilog testbench.
- Verify the design through simulation.
- Analyze the simulation waveform using GTKWave.

---

## 🛠️ Tools Used

- Verilog HDL
- Icarus Verilog
- GTKWave
- GitHub

---

## 📂 Project Structure

```text
prime-number-detector/
│
├── README.md
├── prime_number_detector.v
├── prime_number_detector_tb.v
└── simulation/
    └── prime_number_waveform.png
```

---

## 📖 What is a Prime Number?

A prime number is a positive integer greater than 1 that has exactly two factors:

```text
1 and itself
```

Examples:

```text
2, 3, 5, 7, 11, 13, 17, 19
```

Numbers such as:

```text
4, 6, 8, 9, 10, 12
```

are not prime because they have more than two factors.

---

## ⚙️ Working Principle

The circuit receives an 8-bit number.

The number is checked for divisibility by integers starting from 2.

If the number is divisible by any number other than 1 and itself, it is classified as **not prime**.

Otherwise, it is classified as **prime**.

### Example

For number `7`:

```text
7 ÷ 2 → Not divisible
7 ÷ 3 → Not divisible
7 ÷ 4 → Not divisible
7 ÷ 5 → Not divisible
7 ÷ 6 → Not divisible

Therefore:
7 is PRIME
```

For number `12`:

```text
12 ÷ 2 → Divisible

Therefore:
12 is NOT PRIME
```

---

## 🔌 Input

| Signal | Width | Description |
|--------|-------|-------------|
| `number` | 8 bits | Number to be tested |

---

## 📤 Output

| Signal | Width | Description |
|--------|-------|-------------|
| `is_prime` | 1 bit | 1 = Prime, 0 = Not Prime |

---

## 📊 Example Results

| Number | Prime? |
|--------|--------|
| 0 | No |
| 1 | No |
| 2 | Yes |
| 3 | Yes |
| 4 | No |
| 5 | Yes |
| 7 | Yes |
| 8 | No |
| 11 | Yes |
| 12 | No |
| 13 | Yes |
| 15 | No |
| 17 | Yes |

---

## 💻 Verilog Code

```verilog
module prime_number_detector (
    input wire [7:0] number,
    output reg is_prime
);

    integer i;
    reg prime_flag;

    always @(*) begin

        prime_flag = 1'b1;

        if (number < 2) begin
            prime_flag = 1'b0;
        end

        else begin
            for (i = 2; i < number; i = i + 1) begin
                if ((number % i) == 0)
                    prime_flag = 1'b0;
            end
        end

        is_prime = prime_flag;

    end

endmodule
```

---

## 🧪 Testbench

The testbench checks several values including:

- 0
- 1
- 2
- 3
- 4
- 5
- 7
- 8
- 11
- 12
- 13
- 15
- 17

The testbench also generates a VCD waveform file for GTKWave.

---

## ▶️ Simulation Using Icarus Verilog

### Step 1: Compile

```bash
iverilog -o prime_sim prime_number_detector.v prime_number_detector_tb.v
```

### Step 2: Run

```bash
vvp prime_sim
```

---

## 📊 Expected Output

The terminal will display output similar to:

```text
Time=0   | Number=  0 | Prime=0
Time=10  | Number=  1 | Prime=0
Time=20  | Number=  2 | Prime=1
Time=30  | Number=  3 | Prime=1
Time=40  | Number=  4 | Prime=0
Time=50  | Number=  5 | Prime=1
Time=60  | Number=  7 | Prime=1
Time=70  | Number=  8 | Prime=0
Time=80  | Number= 11 | Prime=1
Time=90  | Number= 12 | Prime=0
Time=100 | Number= 13 | Prime=1
Time=110 | Number= 15 | Prime=0
Time=120 | Number= 17 | Prime=1
```

---

## 📈 Waveform Simulation

The testbench generates:

```text
prime_number.vcd
```

Open it using GTKWave:

```bash
gtkwave prime_number.vcd
```

Add these signals:

```text
number
is_prime
```

The waveform will show `is_prime = 1` for prime numbers and `is_prime = 0` for non-prime numbers.

---

## 📸 Simulation Result

Take a screenshot of your GTKWave simulation and save it as:

```text
simulation/prime_number_waveform.png
```

Add the screenshot to the README:

```markdown
![Prime Number Simulation](simulation/prime_number_waveform.png)
```

---

## ✅ Result

The 8-bit Prime Number Detector was successfully designed and simulated using Verilog HDL.

The circuit correctly identifies whether the given input number is prime.

For example:

```text
7  → PRIME
11 → PRIME
13 → PRIME

8  → NOT PRIME
12 → NOT PRIME
15 → NOT PRIME
```

---

## 📚 Learning Outcomes

After completing this project, you will understand:

- Prime numbers
- Combinational logic
- Verilog `always @(*)`
- For loops in Verilog
- Modulo operation
- Testbench development
- Icarus Verilog simulation
- GTKWave waveform analysis
- GitHub project organization

---

## 👩‍💻 Author

**Satya Nandini**

GitHub Repository:

`prime-number-detector`