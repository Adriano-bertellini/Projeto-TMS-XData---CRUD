unit DTO;

interface

type
   TPedidoTDO = class
   private
    Fid: integer;
    Fcliente: string;
    FdtInicio: Tdate;
    FdtFim: Tdate;
    Fproduto: integer;
   public
      property id: integer read Fid write Fid;
      property cliente: string read Fcliente write Fcliente;
      property dtInicio: Tdate read FdtInicio write FdtInicio;
      property dtFim: Tdate read FdtFim write FdtFim;
      property produto: integer read Fproduto write Fproduto;
   end;

type
   TPedidoDuplicarDTO = class
   private
    FID: Integer;
    FCLIENTE: String;
    FVENDEDOR: String;
    FDATAVENDA: TDate;
   public
      property ID: Integer read FID write FID;
      property CLIENTE: String read FCLIENTE write FCLIENTE;
      property VENDEDOR: String read FVENDEDOR write FVENDEDOR;
      property DATAVENDA: TDate read FDATAVENDA write FDATAVENDA;
   end;

type
   TItensDuplicarDTO = class
      private
    FID: Integer;
    FCODPRODUTO: Integer;
    FCODPEDIDO: Integer;
    FQTDE: Integer;
    FVALORVENDA: currency;
    FVRTOTAL: DOUBLE;
      public
         property ID: Integer read FID write FID;
         property CODPRODUTO: Integer read FCODPRODUTO write FCODPRODUTO;
         property CODPEDIDO: Integer read FCODPEDIDO write FCODPEDIDO;
         property QTDE: Integer read FQTDE write FQTDE;
         property VALORVENDA: currency read FVALORVENDA write FVALORVENDA;
         property VRTOTAL: DOUBLE read FVRTOTAL write FVRTOTAL;
   end;



implementation

end.
