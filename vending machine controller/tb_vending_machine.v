`timescale 1ns/1ps

module tb_vending_machine;

    reg clk;
    reg rst;
    reg coin_5;
    reg coin_10;

    wire dispense;
    wire change;

    vending_machine uut (
        .clk(clk),
        .rst(rst),
        .coin_5(coin_5),
        .coin_10(coin_10),
        .dispense(dispense),
        .change(change)
    );

    // Clock generation
    always #5 clk = ~clk;

    task insert_5;
    begin
        coin_5 = 1'b1;
        @(posedge clk);
        #1;
        coin_5 = 1'b0;
    end
    endtask

    task insert_10;
    begin
        coin_10 = 1'b1;
        @(posedge clk);
        #1;
        coin_10 = 1'b0;
    end
    endtask

    initial begin

        $dumpfile("vending_machine.vcd");
        $dumpvars(0, tb_vending_machine);

        $monitor("Time=%0t | Coin5=%b | Coin10=%b | Dispense=%b | Change=%b",
                 $time, coin_5, coin_10, dispense, change);

        clk = 0;
        rst = 1;
        coin_5 = 0;
        coin_10 = 0;

        #12;
        rst = 0;

        // Test 1: ₹5 + ₹10 = ₹15
        insert_5;
        insert_10;

        #10;

        // Reset
        rst = 1;
        #10;
        rst = 0;

        // Test 2: ₹10 + ₹5 = ₹15
        insert_10;
        insert_5;

        #10;

        // Reset
        rst = 1;
        #10;
        rst = 0;

        // Test 3: ₹10 + ₹10 = ₹20
        // ₹5 change should be returned
        insert_10;
        insert_10;

        #10;

        // Reset
        rst = 1;
        #10;
        rst = 0;

        // Test 4: ₹5 + ₹5 + ₹5 = ₹15
        insert_5;
        insert_5;
        insert_5;

        #20;

        $finish;

    end

endmodule