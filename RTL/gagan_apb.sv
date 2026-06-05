module apb #(
  parameter DATA_WIDTH = 8,
  parameter ADDR_WIDTH = 8,
  parameter MEM_DEPTH  = 16,
  parameter TIME       = 2'd3,        
  
  // State Parameters (Standard APB names)
  parameter IDLE   = 2'b00,
  parameter SETUP  = 2'b01,
  parameter ACCESS = 2'b10
)(
  input  wire pclk,
  input  wire presetn,
  input  wire psel,
  input  wire penable,
  input  wire pwrite,
  input  wire [ADDR_WIDTH-1:0] paddr,
  input  wire [DATA_WIDTH-1:0] pwdata,
  output reg  [DATA_WIDTH-1:0] prdata,
  output reg  pready,
  output reg  pslaverr 
);

  reg [1:0] state, next_state;
  reg [1:0] count;
  reg [DATA_WIDTH-1:0] mem [0:MEM_DEPTH-1];
 
  // Combinational Logic for Next State
  always @(*) begin
    case (state)
      IDLE:   next_state = psel ? SETUP : IDLE;
      
      SETUP:  if(penable)
	      next_state = ACCESS; 
      	      else
	      next_state =IDLE; 
  ACCESS: begin
    if (pready) begin
        if (psel && !penable) 
            next_state = SETUP;
        else
            next_state = IDLE;  
    end
    else begin
        next_state = ACCESS;    
    end
end      
      default: next_state = IDLE;
    endcase
  end

  // Sequential Logic for State and Data Path
  always @(posedge pclk or negedge presetn) begin
    if (!presetn) begin
        state    <= IDLE;
        count    <= 0;
        pready   <= 0;
        prdata   <= 0;
        pslaverr <= 0;
    end else begin
        state <= next_state;

        case (state)
            IDLE: begin
                pready   <= 0;
                pslaverr <= 0;
                count    <= 0;
            end

            SETUP: begin
                // Prepare for access phase
                count    <= 0;
                pready   <= 0;
            end

            ACCESS: begin
                // Handling wait states via 'count'
                if (count < TIME) begin
                    count  <= count + 1;
                    pready <= 0; // Not ready yet
                end else begin
                    pready <= 1; // Signal completion
                    
                    // Address check for Error Signal
                    if (paddr >= MEM_DEPTH) begin
                        pslaverr <= 1'b1;
                        prdata   <= {DATA_WIDTH{1'b0}}; 
                    end else begin
                        pslaverr <= 1'b0;
                        if (pwrite)
                            mem[paddr] <= pwdata;
                        else
                            prdata <= mem[paddr];
                    end
                end
            end
            
            default: state <= IDLE;
        endcase
    end
  end

endmodule
