// FSM - Traffic Light Controller - Haydar Deniz Korkmaz 2210357093

module ELE432AdvDigDsgn_HW1(
	input logic clk,
	input logic reset,
	input logic TAORB,
	output logic [2:0] LA , // [2]=Red, [1]=Yellow, [0]=Green
	output logic [2:0] LB  // [2]=Red, [1]=Yellow, [0]=Green
); 

	typedef enum logic [1:0] {
		S0 = 2'b00 , // A is Green, B is Red
		S1 = 2'b01 , // A is Yellow, B is Red
		S2 = 2'b10 , // A is Red , B is Green
		S3 = 2'b11  // A is Red , B is Yellow
	} state_t; 
	
	state_t current_state , next_state ; 
	logic [3:0] timer; 
	
	// State Register 
	always_ff @(posedge clk or posedge reset) begin
		if(reset) begin
			current_state <= S0; 
			timer <=0;
		end else begin
			current_state <= next_state;
			if (current_state != next_state) 
				timer <= 0; 
			else if (current_state == S1 || current_state == S3)
				timer <= timer + 1 ; 
			end
		end
			
	//Next State Logic
    always_comb begin
        next_state = current_state;
        case (current_state)
            S0: begin
                if (!TAORB) next_state = S1; 
            end
            S1: begin
                if (timer >= 4) next_state = S2; 
            end
            S2: begin
                if (TAORB) next_state = S3; 
            end
            S3: begin
                if (timer >= 4) next_state = S0; 
            end
        endcase
    end

    //Output Logic
    always_comb begin
        case (current_state)
            S0: begin LA = 3'b001; LB = 3'b100; end // Green A, Red B 
            S1: begin LA = 3'b010; LB = 3'b100; end // Yellow A, Red B
            S2: begin LA = 3'b100; LB = 3'b001; end // Red A, Green B 
            S3: begin LA = 3'b100; LB = 3'b010; end // Red A, Yellow B 
            default: begin LA = 3'b100; LB = 3'b100; end
        endcase
    end

endmodule
