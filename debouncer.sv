//==============================================================================
//Pin Fisico -> BTN -> btn_in -> btn_out -> button_in -> button_out -> btn_clean
//==============================================================================

module debouncer #(
    parameter integer MAX_COUNT = 500000

)(
    input  logic clk,
    input  logic reset,
    input  logic button_in_pausa,button_in_play,
    output logic button_out_pausa,button_out_play
);

//Contadores
logic [18:0] counter0;
logic [18:0] counter1;
	
always_ff @(posedge clk) begin
	//Reset
	if (~reset) begin
		counter0 <= '0;
		counter1 <= '0;
		button_out_pausa <= 1'b1;
		button_out_play <= 1'b1;
	end

	else begin
		//Funcion debounce btn pause
		if (button_in_pausa != button_out_pausa) begin
			if (counter0 == MAX_COUNT - 1) begin
				button_out_pausa <= button_in_pausa;
				counter0 <= '0;
			end
			else begin
				counter0 <= counter0 + 1'b1;
			end
		end
		else begin
			counter0 <= '0;
		end
		
		//btn 1
		if (button_in_play != button_out_play) begin
			if (counter1 == MAX_COUNT - 1) begin
				button_out_play <= button_in_play;
				counter1 <= '0;
			end
			else begin
				counter1 <= counter1 + 1'b1;
			end
		end
		else begin
			counter1 <= '0;
		end
		
	end
end
endmodule