module simple_sar_4bit (
    input clk,
    input rst,
    input start,
    input comp_in,           
    output reg [3:0] result, 
    output reg done          
);

    reg [3:0] mask;
    always @(posedge clk or posedge rst) begin
        if (rst) begin
            result <= 4'b0000;
            mask   <= 4'b0000;
            done   <= 1'b0;
        end 
        else if (start) begin
            result <= 4'b1000; 
            mask   <= 4'b1000; 
            done   <= 1'b0;
        end 
        else if (mask != 4'b0000) begin
            if (comp_in == 1'b1) begin
                result <= result | (mask >> 1);
            end else begin
                result <= (result & ~mask) | (mask >> 1);
            end

              mask <= mask >> 1;
            if (mask == 4'b0001) begin
                done <= 1'b1;
            end
        end
    end

endmodule
