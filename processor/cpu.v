module uP(
  input clock, reset,
  inout [7:0] mbr,
  output logic we,
  output logic [7:0] mar, pc, ir);
  
  parameter FETCH = 0, DECODE = 1, EXECUTE = 2;
  reg [1:0] state, nextstate;
  reg [7:0] acc;
  reg [7:0] vaddr;

  initial begin
    $display("time acc  pc  ir mar mbr we");
    $monitor("%4d %3d %3d %3d %3d %3d %b", $time, acc, pc, ir, mar, mbr, we);
  end
  
  always @(posedge clock or posedge reset)
  begin
    if (reset) begin
      pc = 'b0;
      vaddr <= 8'b10000000;
      state <= FETCH;
    end
    else begin
      case(state)
      FETCH: begin
        we <= 0;
        pc <= pc + 1;
        mar <= pc;
      end
      DECODE: begin
        ir = mbr;
        if (ir[7:5] == 3'b000) // Se for LDV ou STVI
          mar <= vaddr; // Use o ponteiro de vídeo 
        else // Senão (LOAD, STORE, ADD, SUB)
         mar <= {4'b1111, ir[3:0]}; // Use o endereço de dados
      end
      EXECUTE: begin
        if (ir[7] == 1'b1)       // JNZ (Jump) 
         pc <= {1'b0, ir[6:0]};

        else if (ir[7:4] == 4'b0000) // LDV (Load Video)
          acc <= mbr; // Mesmo que LOAD

        else if (ir[7:4] == 4'b0001) // STVI (Store Video Incr)
        begin
          we <= 1'b1; // Salva o ACC na memória 
          vaddr <= vaddr + 1; // Incrementa o ponteiro de vídeo 
          if(vaddr > 207) // Se for o fim do framebuffer
            vaddr <= 8'b10000000; // ...volta para 128 
        end

        else if (ir[7:4] == 4'b0100) // LOAD 
          acc <= mbr;

        else if (ir[7:4] == 4'b0101) // ADD 
          acc <= acc + mbr;

        else if (ir[7:4] == 4'b0110) // SUB (Subtract) <--- NOVA
          acc <= acc - mbr; // A operação de subtração

        else if (ir[7:4] == 4'b0011) // STORE
          we <= 1'b1;
      end

      endcase  
      state <= nextstate;                  
    end
  end
  
  always @(*)
    case(state)
      FETCH:   nextstate = DECODE;
      DECODE:  nextstate = EXECUTE;
      EXECUTE: nextstate = FETCH;
      default: nextstate = FETCH; 
    endcase
  
  assign mbr = we ? acc : 'bz;
endmodule

