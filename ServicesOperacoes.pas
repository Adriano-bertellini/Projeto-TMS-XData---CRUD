unit ServicesOperacoes;

interface

uses MyService, SysUtils,
   XData.Server.Module,
   XData.Service.Common,
   XData.Client,
   Data.DB,
   Pessoa.Entity,
   System.Generics.Collections,
   Endereco.Entity,
   Aurelius.Comp.Connection,
   Aurelius.Engine.ObjectManager,
   Aurelius.Linq,
   Aurelius.Comp.Manager,
   Aurelius.Drivers.Interfaces,
   Aurelius.Engine.DatabaseManager,
   Aurelius.Criteria.Linq,
   ConnectionModule,
   XData.QueryBuilder,
   Pedidos,
   DTO;

type

   [ServiceImplementation]
   TMyService = class(TInterfacedObject, IMyService)
   private
      function FiltrarPedidos(DTOParametros: TPedidoTDO): TList<TPedido>;
   end;

implementation

{ TMyService }



function TMyService.FiltrarPedidos(DTOParametros: TPedidoTDO): TList<TPedido>;
var
   ConsultaSQL: IDBStatement;
   ResultadoSQL: IDBResultSet;
   FParams: TObjectList<TDBParam>;
   ArrID: Array of Variant;
   SQL: String;
begin
   FParams := nil;
   try
      SQL := 'SELECT DISTINCT A.ID ' + ' FROM pedido A' +
         ' LEFT OUTER JOIN ITENS B ON B.CODPEDIDO = A.ID ' +
         ' LEFT OUTER JOIN CLIENTES C ON C.ID = A.CLIENTE ' +
         ' LEFT OUTER JOIN CLIENTES D ON D.ID = A.VENDEDOR ' +
         ' WHERE A.datavenda between :DtInicio and :DtFim ';

      FParams := TObjectList<TDBParam>.Create(True);
      FParams.Add(TDBParam.Create('DtInicio', ftDate, DTOParametros.dtInicio));
      FParams.Add(TDBParam.Create('DtFim', ftDate, DTOParametros.DtFim));

      if DTOParametros.id > 0 then
      begin
         SQL := SQL + ' AND A.id = :ID ';
         FParams.Add(TDBParam.Create('id', ftInteger, DTOParametros.id));
      end;

      if DTOParametros.cliente <> '' then
      begin
         SQL := SQL + ' AND upper(C.Nome) LIKE upper(''%''||:CLIENTE||''%'') ';
         FParams.Add(TDBParam.Create('Cliente', ftString,
            DTOParametros.cliente));
      end;

      if DTOParametros.produto > 0 then
      begin
         SQL := SQL + ' AND B.codproduto = :IDProduto ';
         FParams.Add(TDBParam.Create('IDProduto', ftInteger,
            DTOParametros.produto));
      end;

      SQL := SQL + ' ORDER BY A.ID ASC  ';

      ConsultaSQL := TXDataOperationContext.Current.GetManager.Connection.
         CreateStatement;

      ConsultaSQL.SetSQLCommand(SQL);
      ConsultaSQL.SetParams(FParams);

      ResultadoSQL := ConsultaSQL.ExecuteQuery;

      while ResultadoSQL.Next do
      begin
         SetLength(ArrID, Length(ArrID) + 1);
         ArrID[Length(ArrID) - 1] := Integer(ResultadoSQL.GetFieldValue('ID'));
      end;

      if Length(ArrID) = 0 then
         raise Exception.Create
            ('Nenhum pedido encontrado para os parâmetros informados.');

      Result := TXDataOperationContext.Current.GetManager.Find<TPedido>.Add
         (Linq['ID']._In(ArrID)).List;
   finally
      if Assigned(FParams) then
         FParams.Free;
   end;
end;

{ TMyService }

initialization

RegisterServiceType(TMyService);

end.
