//================================
//diseño de contador por Diego M
//19 XI 2026
//================================

module clock #(
	parameter integer TICKS = 50_000_000
)(
	input logic clk,
	input logic reset,
	input logic btn_select, btn_mas, btn_funcion, btn_pausa, btn_play,
	output logic au,bu,cu,du,eu,fu,gu,ad,bd,cd,dd,ed,fd,gd
);
	//señales intermedias
	logic [25:0] divider;
	logic [3:0] segundosU,segundosD;
	logic pausa_cln, play_cln;
	logic btn_ff_out_pausa, btn_ff_out_play;
	logic running;
	
	//modulo de display
	display display_inst(
		.segundosU(segundosU),
		.segundosD(segundosD),
		.au(au),
		.bu(bu),
		.cu(cu),
		.du(du),
		.eu(eu),
		.fu(fu),
		.gu(gu),
		.ad(ad),
		.bd(bd),
		.cd(cd),
		.dd(dd),
		.ed(ed),
		.fd(fd),
		.gd(gd)
	);
	
	sinc sinc_inst(
		.clk(clk),
		.btn_ff_in_pausa(btn_pausa),
		.btn_ff_in_play(btn_play),
		.btn_ff_out_pausa(btn_ff_out_pausa),
		.btn_ff_out_play(btn_ff_out_play)
	);
	
	debouncer #(.MAX_COUNT(500000)) debouncer_inst(
		.clk(clk),
		.reset(reset),
		.button_in_pausa(btn_ff_out_pausa),
		.button_out_pausa(pausa_cln),
		.button_in_play(btn_ff_out_play),
		.button_out_play(play_cln)
	);
	
	always_ff @(posedge clk) begin
	
	//funcion reset
	if (~reset) begin
		divider <= 26'd0;
		segundosU <= 4'd0;
		segundosD <= 4'd0;
		running <= 1'b0;
	end
	
		else begin
			if (pausa_cln == 1'b0) begin
				running <= 1'b0;
				end
				else if (play_cln == 1'b0) begin
					running <= 1'b1;
					end
					else begin
					running <= running;
					end
			if(running == 1'b1) begin
		//funcion contador
			if (divider == TICKS - 1) begin
				divider <= 26'd0;
				if (segundosU == 9) begin
					//contador en 99
					if (segundosD == 9) begin
						segundosU <= 4'd0;
						segundosD <= 4'd0;
					end
					//contador en X9
					else begin
						segundosU <= 4'd0;
						segundosD <= segundosD + 1;
					end
				end
				
				//contador en XX
				else begin
					segundosU <= segundosU + 1;
				end
			end
		
		//funcion suma
			else begin
				divider <= divider + '1;
			end
			end
			else begin
				divider <= divider;
				segundosU <= segundosU;
				segundosD <= segundosD;
			end
		end
	end
endmodule