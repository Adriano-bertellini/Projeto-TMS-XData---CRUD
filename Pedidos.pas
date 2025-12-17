unit Pedidos;

interface

uses Aurelius.Mapping.Attributes, Produtos.Entity, Pessoa.Entity;

type

   [Entity]
   [AutoMapping]
   [Table('PEDIDO')]
   [Sequence('GEN_PEDIDO_ID')]
   [Id('FID', TIdGenerator.IdentityOrSequence)]
   TPedido = class
   private
      [Column('ID')]
      FID: Integer;

      [JoinColumn('CLIENTE', [])]
      FCLIENTE: TClientes;

      [Column('DATAVENDA')]
      FDATAVENDA: TDate;

      [JoinColumn('VENDEDOR', [])]
      FVENDEDOR: TClientes;
   public
      property CLIENTE: TClientes read FCLIENTE write FCLIENTE;
      property DATAVENDA: TDate read FDATAVENDA write FDATAVENDA;
      property VENDEDOR: TClientes read FVENDEDOR write FVENDEDOR;
      property Id: Integer read FID write FID;
   end;

   [Entity]
   [AutoMapping]
   [Table('ITENS')]
   [Sequence('GEN_ITENS_ID')]
   [Id('FID', TIdGenerator.IdentityOrSequence)]
   TItens = class
   private
      [Column('ID')]
      FID: Integer;

      [JoinColumn('CODPEDIDO', [])]
      FCODPEDIDO: TPedido;

      [Column('QTDE', [TColumnProp.Required])]
      FQTDE: Integer;

      [Column('VALORVENDA', [TColumnProp.Required], 15, 2)]
      FVALORVENDA: Currency;

      [Column('VRTOTAL', [TColumnProp.Required], 15, 2)]
      FVRTOTAL: Currency;

      [JoinColumn('CODPRODUTO', [])]
      FCODPRODUTO: TProduto;
   public
      property Id: Integer read FID write FID;
      property CODPEDIDO: TPedido read FCODPEDIDO write FCODPEDIDO;
      property QTDE: Integer read FQTDE write FQTDE;
      property VALORVENDA: Currency read FVALORVENDA write FVALORVENDA;
      property CODPRODUTO: TProduto read FCODPRODUTO write FCODPRODUTO;
      property VRTOTAL: Currency read FVRTOTAL write FVRTOTAL;
   end;

implementation

initialization

RegisterEntity(TPedido);
RegisterEntity(TItens);

end.
