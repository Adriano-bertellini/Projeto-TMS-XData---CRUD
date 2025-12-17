unit Produtos.Entity;

interface

uses Aurelius.Mapping.Attributes, Fabricantes.Entity;

type

   [Entity]
   [AutoMapping]
   [Table('PRODUTOS')]
   TProduto = class
   private
      [Sequence('SEQ_PRODUTO')]
      [Id('FID', TIdGenerator.IdentityOrSequence)]
      [Column('ID')]
      FID: Integer;

//      [Column('FABRICANTE_ID', [TColumnProp.Required])]
//      FFABRICANTE: Integer;
//      {
      [JoinColumn('FABRICANTE_ID', [])]
      FFABRICANTE: TFabricantes;

      [Column('NOME', [TColumnProp.Required], 100)]
      FNOME: String;

      [Column('ALTURA', [], 4, 2)]
      FALTURA: Double;

      [Column('LARGURA', [], 4, 2)]
      FLARGURA: Double;

      [Column('COMPRIMENTO', [], 4, 2)]
      FCOMPRIMENTO: Double;

      [Column('PRECOCOMPRA', [], 15, 2)]
      FPEDIDOCOMPRA: Currency;

      [Column('PRECOVENDA', [], 15, 2)]
      FPRECOVENDA: Currency;
   public
      property Id: Integer read FID write FID;
      property FABRICANTE: TFabricantes read FFABRICANTE write FFABRICANTE;
      property NOME: String read FNOME write FNOME;
      property ALTURA: Double read FALTURA write FALTURA;
      property LARGURA: Double read FLARGURA write FLARGURA;
      property COMPRIMENTO: Double read FCOMPRIMENTO write FCOMPRIMENTO;
      property PRECOCOMPRA: Currency read FPEDIDOCOMPRA write FPEDIDOCOMPRA;
      property PRECOVENDA: Currency read FPRECOVENDA write FPRECOVENDA;
   end;

implementation

initialization

RegisterEntity(TProduto);

end.
