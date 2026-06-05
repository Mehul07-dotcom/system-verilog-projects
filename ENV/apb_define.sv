`define ADDR_WIDTH 4
`define DEPTH 16
`define DATA_WIDTH 8
`define DRAIN_TIME 100
`define TIMEOUT 10000
 enum bit [1:0] {IDLE, READ, WRITE, SIM_RW} trans_kind;


