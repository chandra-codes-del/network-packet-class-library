module packet_test;

  import packet_pkg::*;

  Packet p1;
  Packet shallow_p;
  Packet deep_p;

  Packet pkt_q[$];

  ErrorPacket ep;
  BigPacket bp;

  ErrorPacket ep_copy;
  Header h, h2, h3;

  initial begin

    $display("================================");
    $display(" NETWORK PACKET CLASS LIBRARY");
    $display("================================");

    // Create Header
    h = new(8'd1, 8'd10);

    // Create Base Packet
    p1 = new(32'h1000, 32'hABCD, h);

    // Create ErrorPacket
    h2 = new(8'd2, 8'd20);
  
    ep = new(32'h2000, 32'h1234, h2, 1'b1);

    // Create BigPacket
    h3 = new(8'd3, 8'd30);
    
    bp = new(32'h3000, 32'h5678, h3);

    bp.payload = new[3];

    bp.payload[0] = 8'hAA;
    bp.payload[1] = 8'hBB;
    bp.payload[2] = 8'hCC;

    // Store all objects in Packet queue
    pkt_q.push_back(p1);
    pkt_q.push_back(ep);
    pkt_q.push_back(bp);

    // Polymorphism demonstration
    $display("\n===== POLYMORPHISM =====");

    foreach(pkt_q[i]) begin
      pkt_q[i].print();
    end

    // Shallow copy
    $display("\n===== SHALLOW COPY =====");

    shallow_p = p1;

    $display("Original Header before change:");
    p1.header.print();

    p1.header.version = 8'd9;

    $display("\nOriginal after modification:");
    p1.header.print();

    $display("\nShallow copy after modification:");
    shallow_p.header.print();

    // Deep copy
    $display("\n===== DEEP COPY =====");

    p1.header.version = 8'd1;

    deep_p = p1.copy();

    $display("Original Header before change:");
    p1.header.print();

    p1.header.version = 8'd7;

    $display("\nOriginal after modification:");
    p1.header.print();

    $display("\nDeep copy after modification:");
    deep_p.header.print();

    // Demonstrate $cast
    $display("\n===== TYPE CASTING =====");

    if ($cast(ep_copy, pkt_q[1])) begin
      $display("Successfully cast Packet handle to ErrorPacket");
      ep_copy.print();
    end
    else begin
      $display("Casting failed");
    end

    // Deep copy of derived class
    $display("\n===== BIG PACKET COPY =====");

    deep_p = bp.copy();

    deep_p.print();

    $display("\n================================");
    $display(" SIMULATION COMPLETED");
    $display("================================");

    $finish;

  end

endmodule