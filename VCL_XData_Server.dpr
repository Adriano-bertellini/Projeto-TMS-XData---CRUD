program VCL_XData_Server;

uses
  Vcl.Forms,
  Server in 'Server.pas',
  ConnectionModule in 'ConnectionModule.pas' {FireDacFirebird3Connection: TDataModule},
  MainForm in 'MainForm.pas' {fmServer},
  Endereco.Entity in 'Endereco.Entity.pas',
  Fabricantes.Entity in 'Fabricantes.Entity.pas',
  Pessoa.Entity in 'Pessoa.Entity.pas',
  Produtos.Entity in 'Produtos.Entity.pas',
  ServicesOperacoes in 'ServicesOperacoes.pas',
  MyService in 'MyService.pas',
  Pedidos in 'Pedidos.pas',
  DTO in 'DTO.pas';

{$R *.res}

begin
  Application.Initialize;
  ReportMemoryLeaksOnShutdown := True;
  Application.MainFormOnTaskbar := True;
  Application.CreateForm(TFireDacFirebird3Connection, FireDacFirebird3Connection);
  Application.CreateForm(TfmServer, fmServer);
  Application.Run;
end.
