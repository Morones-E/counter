module display (
	input logic [3:0] segundosU,segundosD,
	output logic au,bu,cu,du,eu,fu,gu,ad,bd,cd,dd,ed,fd,gd
);

	always_comb begin
	au = 1'b1;
	bu = 1'b1;
	cu = 1'b1;
	du = 1'b1;
	eu = 1'b1;
	fu = 1'b1;
	gu = 1'b1;
	ad = 1'b1;
	bd = 1'b1;
	cd = 1'b1;
	dd = 1'b1;
	ed = 1'b1;
	fd = 1'b1;
	gd = 1'b1;
	case (segundosU)
	4'd0: begin au = 1'b0;
					bu = 1'b0;
					cu = 1'b0;
					du = 1'b0;
					eu = 1'b0;
					fu = 1'b0;
					gu = 1'b1;
			end
	4'd1: begin au = 1'b1;
					bu = 1'b0;
					cu = 1'b0;
					du = 1'b1;
					eu = 1'b1;
					fu = 1'b1;
					gu = 1'b1;
			end
	4'd2: begin au = 1'b0;
					bu = 1'b0;
					cu = 1'b1;
					du = 1'b0;
					eu = 1'b0;
					fu = 1'b1;
					gu = 1'b0;
			end
	4'd3: begin au = 1'b0;
					bu = 1'b0;
					cu = 1'b0;
					du = 1'b0;
					eu = 1'b1;
					fu = 1'b1;
					gu = 1'b0;
			end
	4'd4: begin au = 1'b1;
					bu = 1'b0;
					cu = 1'b0;
					du = 1'b1;
					eu = 1'b1;
					fu = 1'b0;
					gu = 1'b0;
			end
	4'd5: begin au = 1'b0;
					bu = 1'b1;
					cu = 1'b0;
					du = 1'b0;
					eu = 1'b1;
					fu = 1'b0;
					gu = 1'b0;
			end
	4'd6: begin au = 1'b0;
					bu = 1'b1;
					cu = 1'b0;
					du = 1'b0;
					eu = 1'b0;
					fu = 1'b0;
					gu = 1'b0;
			end
	4'd7: begin au = 1'b0;
					bu = 1'b0;
					cu = 1'b0;
					du = 1'b1;
					eu = 1'b1;
					fu = 1'b1;
					gu = 1'b0;
			end
	4'd8: begin au = 1'b0;
					bu = 1'b0;
					cu = 1'b0;
					du = 1'b0;
					eu = 1'b0;
					fu = 1'b0;
					gu = 1'b0;
			end
	4'd9: begin au = 1'b0;
					bu = 1'b0;
					cu = 1'b0;
					du = 1'b1;
					eu = 1'b1;
					fu = 1'b0;
					gu = 1'b0;
			end
	4'd10: begin au = 1'b1;
					bu = 1'b1;
					cu = 1'b1;
					du = 1'b1;
					eu = 1'b1;
					fu = 1'b1;
					gu = 1'b1;
			end
	4'd11: begin au = 1'b1;
					bu = 1'b1;
					cu = 1'b1;
					du = 1'b1;
					eu = 1'b1;
					fu = 1'b1;
					gu = 1'b1;
			end
	4'd12: begin au = 1'b1;
					bu = 1'b1;
					cu = 1'b1;
					du = 1'b1;
					eu = 1'b1;
					fu = 1'b1;
					gu = 1'b1;
			end
	4'd13: begin au = 1'b1;
					bu = 1'b1;
					cu = 1'b1;
					du = 1'b1;
					eu = 1'b1;
					fu = 1'b1;
					gu = 1'b1;
			end
	4'd14: begin au = 1'b1;
					bu = 1'b1;
					cu = 1'b1;
					du = 1'b1;
					eu = 1'b1;
					fu = 1'b1;
					gu = 1'b1;
			end
	4'd15: begin au = 1'b1;
					bu = 1'b1;
					cu = 1'b1;
					du = 1'b1;
					eu = 1'b1;
					fu = 1'b1;
					gu = 1'b1;
			end
	endcase
	case (segundosD)
	4'd0: begin ad = 1'b0;
					bd = 1'b0;
					cd = 1'b0;
					dd = 1'b0;
					ed = 1'b0;
					fd = 1'b0;
					gd = 1'b1;
			end
	4'd1: begin ad = 1'b1;
					bd = 1'b0;
					cd = 1'b0;
					dd = 1'b1;
					ed = 1'b1;
					fd = 1'b1;
					gd = 1'b1;
			end
	4'd2: begin ad = 1'b0;
					bd = 1'b0;
					cd = 1'b1;
					dd = 1'b0;
					ed = 1'b0;
					fd = 1'b1;
					gd = 1'b0;
			end
	4'd3: begin ad = 1'b0;
					bd = 1'b0;
					cd = 1'b0;
					dd = 1'b0;
					ed = 1'b1;
					fd = 1'b1;
					gd = 1'b0;
			end
	4'd4: begin ad = 1'b1;
					bd = 1'b0;
					cd = 1'b0;
					dd = 1'b1;
					ed = 1'b1;
					fd = 1'b0;
					gd = 1'b0;
			end
	4'd5: begin ad = 1'b0;
					bd = 1'b1;
					cd = 1'b0;
					dd = 1'b0;
					ed = 1'b1;
					fd = 1'b0;
					gd = 1'b0;
			end
	4'd6: begin ad = 1'b0;
					bd = 1'b1;
					cd = 1'b0;
					dd = 1'b0;
					ed = 1'b0;
					fd = 1'b0;
					gd = 1'b0;
			end
	4'd7: begin ad = 1'b0;
					bd = 1'b0;
					cd = 1'b0;
					dd = 1'b1;
					ed = 1'b1;
					fd = 1'b1;
					gd = 1'b0;
			end
	4'd8: begin ad = 1'b0;
					bd = 1'b0;
					cd = 1'b0;
					dd = 1'b0;
					ed = 1'b0;
					fd = 1'b0;
					gd = 1'b0;
			end
	4'd9: begin ad = 1'b0;
					bd = 1'b0;
					cd = 1'b0;
					dd = 1'b1;
					ed = 1'b1;
					fd = 1'b0;
					gd = 1'b0;
			end
	4'd10: begin ad = 1'b1;
					bd = 1'b1;
					cd = 1'b1;
					dd = 1'b1;
					ed = 1'b1;
					fd = 1'b1;
					gd = 1'b1;
			end
	4'd11: begin ad = 1'b1;
					bd = 1'b1;
					cd = 1'b1;
					dd = 1'b1;
					ed = 1'b1;
					fd = 1'b1;
					gd = 1'b1;
			end
	4'd12: begin ad = 1'b1;
					bd = 1'b1;
					cd = 1'b1;
					dd = 1'b1;
					ed = 1'b1;
					fd = 1'b1;
					gd = 1'b1;
			end
	4'd13: begin ad = 1'b1;
					bd = 1'b1;
					cd = 1'b1;
					dd = 1'b1;
					ed = 1'b1;
					fd = 1'b1;
					gd = 1'b1;
			end
	4'd14: begin ad = 1'b1;
					bd = 1'b1;
					cd = 1'b1;
					dd = 1'b1;
					ed = 1'b1;
					fd = 1'b1;
					gd = 1'b1;
			end
	4'd15: begin ad = 1'b1;
					bd = 1'b1;
					cd = 1'b1;
					dd = 1'b1;
					ed = 1'b1;
					fd = 1'b1;
					gd = 1'b1;
			end
	endcase
	end
endmodule