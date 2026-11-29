module sinc (
	input logic clk,
	input logic btn_ff_in_pausa, btn_ff_in_play,
	output logic btn_ff_out_pausa, btn_ff_out_play
);

	logic pausa, play;
	
	always_ff @(posedge clk) begin
		pausa <= btn_ff_in_pausa;
		btn_ff_out_pausa <= pausa;
		play <= btn_ff_in_play;
		btn_ff_out_play <= play;
	end
endmodule