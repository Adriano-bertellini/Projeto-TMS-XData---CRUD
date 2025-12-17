unit Fabricantes.Entity;

interface

uses Pessoa.Entity, Aurelius.Mapping.Attributes;

type
   [Entity]
   [AutoMapping]
   TFabricantes = class
   private
      [Sequence('SEQ_FABRICANTES')]
      [Id('FID', TIdGenerator.IdentityOrSequence)]
      [Column('ID')]
      FID: Integer;

      [Column('NOME', [TColumnProp.Required], 100)]
      FNOME: String;
   public
      property Id: Integer read FID Write FID;
      property NOME: String read FNOME write FNOME;
   end;

implementation

initialization

RegisterEntity(TFabricantes);

end.
