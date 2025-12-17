program Projeto;

uses
  Vcl.Forms,
  Endereco.Entity in 'Endereco.Entity.pas',
  Fabricantes.Entity in 'Fabricantes.Entity.pas',
  Pessoa.Entity in 'Pessoa.Entity.pas',
  Produtos.Entity in 'Produtos.Entity.pas',
  uFormMain in 'uFormMain.pas' {FormMain},
  MyService in 'MyService.pas',
  Pedidos in 'Pedidos.pas';

{$R *.res}

begin
  ReportMemoryLeaksOnShutdown := True;
  Application.Initialize;
  Application.MainFormOnTaskbar := True;
  Application.CreateForm(TFormMain, FormMain);
  Application.Run;
end.
