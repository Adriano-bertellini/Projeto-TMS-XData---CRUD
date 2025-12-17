unit Pessoa.Entity;

interface

uses
   Aurelius.Mapping.Attributes;

type
   [Entity]
   [AutoMapping]
   [Table('CLIENTES')]
   TClientes = class
   private
      [Sequence('SEQ_CLIENTES')]
      [Id('FID', TIdGenerator.IdentityOrSequence)]
      [Column('ID')]
      FID: Integer;

      [Column('NOME', [TColumnProp.Required], 100)]
      FNOME: String;

      [Column('DATANASCIMENTO')]
      FDATANASCIMENTO: TDate;

      [Column('TELEFONE', [TColumnProp.Required], 20)]
      FTELEFONE: string;

      [Column('DOCUMENTO', [TColumnProp.Required], 20)]
      FDOCUMENTO: string;
   public
      property ID: Integer read FID write FID;
      property DATANASCIMENTO: TDate read FDATANASCIMENTO write FDATANASCIMENTO;
      property TELEFONE: string read FTELEFONE write FTELEFONE;
      property NOME: String read FNOME write FNOME;
      property DOCUMENTO: String read FDOCUMENTO write FDOCUMENTO;
   end;

implementation

initialization
   RegisterEntity(TClientes);

end.
