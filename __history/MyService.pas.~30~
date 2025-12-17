unit MyService;

interface

uses XData.Service.Common, System.Generics.Collections, Pessoa.Entity,
   Endereco.Entity,
   Pedidos,
   DTO;

type

   [ServiceContract]
   IMyService = interface(IInvokable)
      ['{CBEB202F-9C48-4253-B769-46E99280554A}']
      function FiltrarPedidos(DTOParametros: TPedidoTDO): TList<TPedido>;
   end;

implementation

initialization

RegisterServiceType(TypeInfo(IMyService));

end.
