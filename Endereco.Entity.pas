unit Endereco.Entity;

interface

uses
  Aurelius.Mapping.Attributes, Pessoa.Entity;

type
   [Entity]
   [AutoMapping]
   [Table('ENDERECO')]
   TEndereco = class
    private
      [Sequence('SEQ_ENDERECO')]
      [Id('FID', TIdGenerator.IdentityOrSequence)]
      [Column('ID')]
      FID: Integer;

      [Association([TAssociationProp.Required], CascadeTypeAll)]
      [JoinColumn('CLIENTES_ID',[])]
      FClientes: TClientes;

      [Column('PROPIEDADE', [TColumnProp.Required], 100)]
      FPropiedade:  string;

      [Column('LOGRADOURO', [TColumnProp.Required], 100)]
      FLogradouro:  string;

      [Column('BAIRRO', [TColumnProp.Required], 100)]
      FBairro:      string;

      [Column('CIDADE', [TColumnProp.Required], 100)]
      FCidade:      string;

      [Column('UF', [TColumnProp.Required])]
      FUF:          Integer;

      [Column('NUMERO')]
      FNumero: Integer;

      [Column('CEP', [TColumnProp.Required], 10)]
      FCEP:      string;

      [Column('REFERENCIA', [TColumnProp.Required], 150)]
      FReferencia:      string;
    public
      property ID: Integer read FID write FID;
      property PROPIEDADE: string read FPropiedade write FPropiedade;
      property CLIENTES: TClientes read FClientes write FClientes;
      property LOGRADOURO: string read FLogradouro write FLogradouro;
      property BAIRRO: string read FBairro write FBairro;
      property CIDADE: string read FCidade write FCidade;
      property UF: Integer read FUF write FUF;
      property NUMERO: integer read FNumero write FNumero;
      property CEP: String read FCEP write FCEP;
      property REFERENCIA: string read FReferencia write FReferencia;
  end;

implementation

initialization
   RegisterEntity(TEndereco);

end.
