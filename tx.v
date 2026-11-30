module uart_transmitter(input clk,wr_enb,enb,rst,input [7:0] data_in,output reg tx_serial_data,busy);
  parameter idle = 2'b00,
  			start= 2'b01,
  			data = 2'b10,
  			stop = 2'b11;
  
  reg [7:0] temp;
  reg [1:0] state;
  reg [2:0] index;
  
//   always @(posedge clk) begin
//     if (rst) begin
//       temp <= 0;
//       tx_serial_data <= 1'b1;
//       state <= idle;
//     end
//   end
  
  always @(posedge clk) begin
    if (rst) begin
      temp <= 0;
      tx_serial_data <= 1'b1;
      state <= idle;
      index <= 0;
    end
    else begin
    case (state) 
      idle : begin
        if(wr_enb) begin
          temp <= data_in;
          index <= 0;
          tx_serial_data <= 1'b1;
          state <= start;
        end
        else 
          state <= idle;
      end
      
      start : begin 
        if(enb) begin
          tx_serial_data <= 1'b0;
          state <= data;
        end
        else 
          state <= start;
      end
      
      data : begin 
        if(enb) begin
          tx_serial_data <= temp[index];
        	if(index == 7)
          		state <= stop;
        	else 
          		index <= index  + 1'b1;
        end
      end
      
      stop : begin
        if(enb) begin
          state <= idle;
          tx_serial_data <= 1'b1;
        end 
      end
      default : begin
        state <= idle;
        tx_serial_data <= 1'b1;
      end
    endcase
    end
  end
  
  assign busy = (state != idle); 
endmodule 
