
module baud_rate_generator(input clk,output tx_enable , rx_enable);
  reg [12:0] tx_counter;
  reg [9:0] rx_counter;
  
  always @(posedge clk) begin
    if(tx_counter == 5207)
      tx_counter <= 0;
    else
      tx_counter <= tx_counter +1;
  end
  
  always @(posedge clk) begin
    if (rx_counter == 650)
      rx_counter <= 0;
    else
      rx_counter <= rx_counter + 1;
  end
  
  assign tx_enable = (tx_counter == 5208);
  assign rx_enable = (rx_counter == 651);
endmodule
  
