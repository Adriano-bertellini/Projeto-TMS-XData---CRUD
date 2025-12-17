unit ConnectionModule;

interface

uses
  Aurelius.Drivers.Interfaces,
  Aurelius.Drivers.FireDac,  
  FireDAC.Dapt,
  System.SysUtils, System.Classes, FireDAC.Stan.Intf, FireDAC.Stan.Option,
  FireDAC.Stan.Error, FireDAC.UI.Intf, FireDAC.Phys.Intf, FireDAC.Stan.Def,
  FireDAC.Stan.Pool, FireDAC.Stan.Async, FireDAC.Phys, FireDAC.VCLUI.Wait,
  Aurelius.Sql.Firebird3, Aurelius.Schema.Firebird3, Aurelius.Comp.Connection,
  Data.DB, FireDAC.Comp.Client, FireDAC.Phys.FB, FireDAC.Phys.FBDef,
  FireDAC.Phys.IBBase, Aurelius.Engine.ObjectManager, Aurelius.Linq,
  Aurelius.Comp.Manager, Aurelius.Engine.DatabaseManager;

type
  TFireDacFirebird3Connection = class(TDataModule)
    Connection: TFDConnection;
    AurConexao: TAureliusConnection;
    FDPhysFBDriverLink1: TFDPhysFBDriverLink;
    Manager: TAureliusManager;
  private
  public
    class function CreateConnection: IDBConnection;
    class function CreateFactory: IDBConnectionFactory;
    class function CreateManager: TObjectManager;
    class function CreatePool(APoolSize: Integer): IDBConnectionPool;
  end;

var
  FireDacFirebird3Connection: TFireDacFirebird3Connection;

implementation

{%CLASSGROUP 'Vcl.Controls.TControl'}

uses
  XData.Aurelius.ConnectionPool,
  Aurelius.Drivers.Base;

{$R *.dfm}

{ TMyConnectionModule }

class function TFireDacFirebird3Connection.CreateConnection: IDBConnection;
begin
  Result := FireDacFirebird3Connection.AurConexao.CreateConnection;
end;

class function TFireDacFirebird3Connection.CreateFactory: IDBConnectionFactory;
begin
  Result := TDBConnectionFactory.Create(
    function: IDBConnection
    begin
      Result := CreateConnection;
    end
  );
end;

class function TFireDacFirebird3Connection.CreateManager: TObjectManager;
begin
   Result := TObjectManager.Create(CreateConnection);
end;

class function TFireDacFirebird3Connection.CreatePool(APoolSize: Integer): IDBConnectionPool;
begin
  Result := TDBConnectionPool.Create(APoolSize, CreateFactory);
end;

end.
