/*
module apb_rtl#(parameter ADDR_WIDTH =4,
                parameter DATA_WIDTH =8)(       //signal declaaration
input pclk,presetn,pselx,penable,pwrite,
  input [ADDR_WIDTH-1:0]padder,
input [DATA_WIDTH-1:0] pwdata,

output reg [DATA_WIDTH-1:0]prdata,
output reg pslverr,
output  reg pready);
//integer i;

//state declaaration



parameter IDLE = 2'b00,
          SETUP = 2'B01,
          ACCESS = 2'B10;
  parameter MAX=2;
  reg [MAX-1:0]count;
    reg [1:0] ps,ns;
    
    // array declaration
    reg [DATA_WIDTH:0] mem [0:(1<<ADDR_WIDTH)-1];
    
    //present state logic 
    
   always @(posedge pclk or negedge presetn)
   begin
        if(!presetn) 
           ps<=IDLE;
        else 
           ps<=ns;
           
   end
     
     
     

  //next state logic
  
  
  always@(*)begin
      ns=ps;
    case(ps)
      
      IDLE: begin
        if(pselx && !penable)
           ns =  SETUP;
        else
          ns = IDLE;
      end
      
      SETUP: begin
        if(pselx && penable)
          ns = ACCESS;
        else
          ns = IDLE;
      end
      
      ACCESS: begin
          if(pready)
          begin
        if(pselx &&! penable)
          ns = SETUP;
      else 
       ns=IDLE;
   end
   end
   default : ns=IDLE;
//           else 
//             ns = IDLE;
             
       
      
    endcase
  end
  
  //active age logic
  
  always @(posedge pclk or negedge presetn )
    begin
      if(!presetn)
        begin
          pslverr<=0;
          pready<=1'b0;
          count<=0;
       //   for(i=0; i<(1<<ADDR_WIDTH); i=i+1)
          //  mem[i]<=0;
        end
      
      else //presetn else
        begin
          case(ps)
            IDLE: begin
              pready<=1'b0;
              count<= 0;
              pslverr<=0;
            end
            
            SETUP: begin
              pready<=1'b0;
              count<=0;
            end
            
            
            ACCESS: begin
              if(count<MAX)
                begin
                  count<=count+1'b1;
                  pready<=0;
                end
              else //counter else
                begin
                  pready<=1'b1;
                  if(count==MAX)begin
                    if(padder==4'b0101 || padder>4'b1111)
                      
                      pslverr <= 1'b1;
                    else 
                      begin //invalid adress else
                      pslverr <= 1'b0;
                        if(pwrite)
                          mem[padder]<=pwdata;
                          //$display("accesing this branch");end
                        
                        else 
                          prdata<= mem[padder];
                      end
                  end
                  count <= 0;
                end            
              end
          endcase
        end
    end
      endmodule
            
            
                                
*/
//=================new design ===================================//


module APBSlave #(parameter ADDR_WIDTH =8, DATA_WIDTH=8,DEPTH=2**ADDR_WIDTH)(
 input PCLK, PRESETn, PWRITE, PENABLE, PSEL0,
 input [ADDR_WIDTH-1:0] PADDR,
 input [DATA_WIDTH-1:0] PWDATA,
 output reg PREADY, PSLVERR,
 output reg [DATA_WIDTH-1:0] PRDATA
);
 integer i;
parameter IDLE=2'b00, 
          SETUP=2'b01,
          ACCESS=2'b10;
          
reg [1:0]count=0;
parameter WAIT=3;
parameter MEM_ADDR=40;
reg [1:0] present_state, next_state;
reg [DATA_WIDTH-1:0] mem [0:DEPTH-1];
  
  always @(posedge PCLK or negedge PRESETn)begin
    if(!PRESETn)begin
      for(i=0;i<DEPTH;i=i+1)
        begin
          mem[i]<={ADDR_WIDTH{1'b0}};
        end
          present_state<=IDLE;
    end
    else
      present_state<=next_state;
  end  
  always @(*)
    begin
      case(present_state)
        IDLE: 
             begin
           PSLVERR=1'b0;
               if(PSEL0)
                 next_state=SETUP;
               else
                 next_state=IDLE;
               
             end
        
        SETUP:
             begin
             PSLVERR=1'b0;
               if(PENABLE)      //next_state=ACCESS?
          	      next_state=ACCESS;
               else
                 next_state=IDLE;
//$info("protocol violation");
             end
        ACCESS:
              begin
              $display("in access");
                if(PREADY)
                  begin
                    if(PWRITE)      		//write
                      begin
                        
                        PSLVERR=(PADDR >= MEM_ADDR)? 1 : 0;
                      end
                    else					//read
                      begin
                       
                          PSLVERR=(PADDR >= MEM_ADDR)? 1 : 0;
                  end
                  if(PSEL0)
                          next_state=SETUP;
                        else
                          next_state=IDLE;
                      end
                else
                          next_state=ACCESS;
              end
      endcase
    end
    
    always @(posedge PCLK)begin
     if(PREADY && PWRITE && PRESETn && present_state==ACCESS)
         mem[PADDR]<=PWDATA;
     else if(PREADY && !PWRITE && PRESETn && present_state==ACCESS)
         PRDATA <= mem[PADDR];
      end
   
   //wait statement for PREADY signal
    always @(posedge PCLK)
    begin
    count=count+1;
    if(count==WAIT)
     PREADY<=1'b1;
     else
     PREADY<=1'b0;
    end
endmodule
                     


