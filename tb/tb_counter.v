
`timescale 1ns/1ps

module tb_counter;

    reg clk;
    reg rst;
    reg en;

    wire [3:0] count;

    integer errors;

    // DUT instantiation
    counter #(
        .WIDTH(4)
    ) dut (
        .clk(clk),
        .rst(rst),
        .en(en),
        .count(count)
    );

    // Clock generation: 10 ns period
    always #5 clk = ~clk;

    // Test task
    task check_count;
        input [3:0] expected;
        begin
            if (count !== expected) begin
                $display("FAIL: Expected=%0d, Got=%0d",
                         expected, count);
                errors = errors + 1;
            end
            else begin
                $display("PASS: Count=%0d", count);
            end
        end
    endtask

    initial begin
        clk = 0;
        rst = 0;
        en = 0;
        errors = 0;
$dumpfile("sim/counter.vcd");
$dumpvars(0, tb_counter);

        // Test 1: Reset
        rst = 1;
        @(posedge clk);
        #1;
        check_count(0);

        // Test 2: Enable counting
        rst = 0;
        en = 1;

        repeat (5) begin
            @(posedge clk);
            #1;
        end
        check_count(5);

        // Test 3: Hold
        en = 0;
        repeat (3) begin
            @(posedge clk);
            #1;
        end
        check_count(5);

        // Test 4: Overflow
        en = 1;
        repeat (11) begin
            @(posedge clk);
            #1;
        end
        check_count(0);

        // Test 5: Reset priority
        rst = 1;
        en = 1;
        @(posedge clk);
        #1;
        check_count(0);

        // Final result
        if (errors == 0)
            $display("ALL TESTS PASSED!");
        else
            $display("TESTS FAILED: %0d errors", errors);

        $finish;
    end

endmodule

