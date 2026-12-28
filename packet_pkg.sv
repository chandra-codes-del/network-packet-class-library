// Code your design here

package packet_pkg;

  // Nested Header class
  class Header;

    bit [7:0] version;
    bit [7:0] packet_type;

    function new(bit [7:0] version = 8'd1,
                 bit [7:0] packet_type = 8'd0);
      this.version = version;
      this.packet_type = packet_type;
    endfunction

    function void print();
      $display("Header Version: %0d", version);
      $display("Packet Type: %0d", packet_type);
    endfunction

    function Header copy();
      Header h;
      h = new(this.version, this.packet_type);
      return h;
    endfunction

  endclass

  // Base class Packet
  class Packet;

    bit [31:0] addr;
    bit [31:0] data;
    Header header;

    function new(bit [31:0] addr = 0,
                 bit [31:0] data = 0,
                 Header header = null);

      this.addr = addr;
      this.data = data;

      if (header == null)
        this.header = new();
      else
        this.header = header;

    endfunction

    virtual function void print();

      $display("\n--- Packet ---");
      $display("Address: %0h", addr);
      $display("Data: %0h", data);

      header.print();

    endfunction

    virtual function Packet copy();

      Packet p;
      p = new(this.addr, this.data, this.header.copy());
      return p;

    endfunction

  endclass

  // Derived class ErrorPacket
  class ErrorPacket extends Packet;

    bit error_flag;

    function new(bit [31:0] addr = 0,
                 bit [31:0] data = 0,
                 Header header = null,
                 bit error_flag = 0);

      super.new(addr, data, header);
      this.error_flag = error_flag;

    endfunction

    virtual function void print();

      $display("\n--- Error Packet ---");
      super.print();
      $display("Error Flag: %0b", error_flag);

    endfunction

    virtual function Packet copy();

      ErrorPacket ep;

      ep = new(this.addr,
               this.data,
               this.header.copy(),
               this.error_flag);

      return ep;

    endfunction

  endclass

  // Derived class BigPacket
  class BigPacket extends Packet;

    bit [7:0] payload[];

    function new(bit [31:0] addr = 0,
                 bit [31:0] data = 0,
                 Header header = null);

      super.new(addr, data, header);

    endfunction

    virtual function void print();

      $display("\n--- Big Packet ---");
      super.print();

      $display("Payload:");

      foreach(payload[i])
        $display("Payload[%0d] = %0h", i, payload[i]);

    endfunction

    virtual function Packet copy();

      BigPacket bp;

      bp = new(this.addr,
               this.data,
               this.header.copy());

      bp.payload = new[this.payload.size()];

      foreach(this.payload[i])
        bp.payload[i] = this.payload[i];

      return bp;

    endfunction

  endclass

endpackage