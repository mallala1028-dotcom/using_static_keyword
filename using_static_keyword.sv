class packet;
  
  byte pack_id;
  
  //static property to keep track no of packets can be created
  static byte no_of_packs_created;
  
  //constructor
  function new();
    no_of_packs_created++;//incrementing count
    pack_id=no_of_packs_created;
  endfunction
  
  function void display();
    $display("-------------------------");
    $display("pack_id=%0d",pack_id);
    $display("-------------------------");
  endfunction
endclass

module sv_constr;
  packet pkt[3];
  initial begin
    foreach(pkt[i])begin
      pkt[i]=new();
      pkt[i].display();
    end
  end
endmodule
  
  
  
  
  
  

