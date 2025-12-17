unit uFormMain;

interface

uses
   Winapi.Windows,
   Winapi.Messages,
   System.SysUtils,
   System.Variants,
   System.Classes,
   Vcl.Graphics,
   Vcl.Controls,
   Vcl.Forms,
   Vcl.Dialogs,
   Vcl.StdCtrls,
   Vcl.ExtCtrls,
   Vcl.Imaging.pngimage,
   System.ImageList,
   Vcl.ImgList,
   Vcl.ComCtrls,
   Vcl.Buttons,
   Data.DB,
   FireDAC.Stan.Intf,
   FireDAC.Stan.Option,
   FireDAC.Stan.Param,
   FireDAC.Stan.Error,
   FireDAC.DatS,
   FireDAC.Phys.Intf,
   FireDAC.DApt.Intf,
   FireDAC.Comp.DataSet,
   FireDAC.Comp.Client,
   Vcl.Grids,
   Vcl.DBGrids,
   System.Math,
   ShellAPI,
   cxGraphics,
   cxControls,
   cxLookAndFeels,
   cxLookAndFeelPainters,
   cxContainer,
   cxEdit,
   dxCore,
   cxDateUtils,
   cxTextEdit,
   cxMaskEdit,
   cxDropDownEdit,
   cxCalendar,
   Aurelius.Sql.Firebird,
   Aurelius.Schema.Firebird,
   Aurelius.Drivers.FireDAC,
   FireDAC.UI.Intf,
   FireDAC.Stan.Def,
   FireDAC.Stan.Pool,
   FireDAC.Stan.Async,
   FireDAC.Phys,
   FireDAC.Phys.FB,
   FireDAC.Phys.FBDef,
   FireDAC.VCLUI.Wait,
   FireDAC.DApt,
   FireDAC.Comp.UI,
   FireDAC.Phys.IBBase,
   Aurelius.Comp.Connection,
   Aurelius.Engine.ObjectManager,
   Aurelius.Linq,
   Aurelius.Comp.Manager,
   Aurelius.Drivers.Interfaces,
   Aurelius.Engine.DatabaseManager,
   Data.DBXCommon,
   cxStyles,
   cxCustomData,
   cxFilter,
   cxData,
   cxDataStorage,
   cxNavigator,
   cxDBData,
   cxGridCustomTableView,
   cxGridTableView,
   cxGridDBTableView,
   cxGridLevel,
   cxClasses,
   cxGridCustomView,
   cxGrid,
   cxCurrencyEdit,
   Vcl.Mask, Vcl.DBCtrls,
   Aurelius.Criteria.Linq,
   System.Generics.Collections,
   Aurelius.Bind.BaseDataset,
   Aurelius.Bind.DataSet,
   System.JSON,
   IdHTTP,
   System.Net.HttpClient,
   System.Net.URLClient,
   System.Net.HttpClientComponent,
   xData.Client,
   Pessoa.Entity,
   Endereco.Entity,
   Fabricantes.Entity,
   Produtos.Entity,
   MyService,
   ConnectionModule,
   ACBrBase,
   ACBrEnterTab,
   Pedidos, cxLabel, cxDBLabel, cxDBEdit,
   xData.QueryBuilder, System.Actions, Vcl.ActnList,
   DTO;

type
   TFormMain = class(TForm)
      Panel2: TPanel;
      pnlBotoesMenu: TPanel;
      btnProdutos: TSpeedButton;
      btnFabricantes: TSpeedButton;
      btnClientes: TSpeedButton;
      PageControl1: TPageControl;
      TabClientes: TTabSheet;
      TabFabricantes: TTabSheet;
      TabProdutos: TTabSheet;
      pNlBotoesProdutos: TPanel;
      SpeedButton5: TSpeedButton;
      SpeedButton4: TSpeedButton;
      SpeedButton6: TSpeedButton;
      pnlProduto: TPanel;
      SpeedButton7: TSpeedButton;
      pnlGridProdutos: TPanel;
      cxGridProdutos: TcxGridDBTableView;
      cxGrid1Level1: TcxGridLevel;
      cxGrid1: TcxGrid;
      pnlBotoesFabricante: TPanel;
      btnEditarFabricante: TSpeedButton;
      btnExcluirFabricante: TSpeedButton;
      btnCriarFabricante: TSpeedButton;
      pnlGridFabricante: TPanel;
      cxGrid2: TcxGrid;
      cxGridFabricante: TcxGridDBTableView;
      cxGridLevel1: TcxGridLevel;
      pnlFabricante: TPanel;
      SpeedButton11: TSpeedButton;
      pnlBotoesCliente: TPanel;
      btnEditar: TSpeedButton;
      btnExcluir: TSpeedButton;
      btnCriar: TSpeedButton;
      pnlGridCliente: TPanel;
      cxGrid3: TcxGrid;
      cxGridClientes: TcxGridDBTableView;
      cxGridLevel2: TcxGridLevel;
      pnlCliente: TPanel;
      btnSalvar: TSpeedButton;
      FDPhysFBDriverLink1: TFDPhysFBDriverLink;
      Label6: TLabel;
      edtFabricante: TEdit;
      edtNomeProduto: TEdit;
      Label7: TLabel;
      lblFabricante: TLabel;
      edtAltura: TEdit;
      Label9: TLabel;
      edtLargura: TEdit;
      Label10: TLabel;
      Label11: TLabel;
      edtComprimento: TEdit;
      Label8: TLabel;
      Label12: TLabel;
      edtPrecoVenda: TcxCurrencyEdit;
      edtPrecoCompra: TcxCurrencyEdit;
      Memo1: TMemo;
      GroupBox1: TGroupBox;
      Label1: TLabel;
      Label2: TLabel;
      Label3: TLabel;
      Label4: TLabel;
      Label20: TLabel;
      edtNomeCliente: TEdit;
      edtTelefone: TEdit;
      edtDocumento: TEdit;
      edtDataNascimento: TcxDateEdit;
      Label14: TLabel;
      Label15: TLabel;
      Label16: TLabel;
      Label17: TLabel;
      Label19: TLabel;
      edtBairroCliente: TEdit;
      edtCidadeCliente: TEdit;
      edtCEPCliente: TEdit;
      edtNumeroCliente: TEdit;
      cmbEstado: TComboBox;
      AurSetClientes: TAureliusDataset;
      AurSetProdutos: TAureliusDataset;
      AurSetFabricantes: TAureliusDataset;
      DSProdutos: TDataSource;
      DSClientes: TDataSource;
      DSFabricantes: TDataSource;
      AurSetClientesID: TIntegerField;
      AurSetClientesDATANASCIMENTO: TDateField;
      AurSetClientesNOME: TStringField;
      AurSetClientesDOCUMENTO: TStringField;
      AurSetClientesTELEFONE: TStringField;
      AurSetFabricantesID: TIntegerField;
      AurSetFabricantesNOME: TStringField;
      AurSetProdutosID: TIntegerField;
      AurSetProdutosFABRICANTEID: TIntegerField;
      AurSetProdutosNOME: TStringField;
      AurSetProdutosALTURA: TFloatField;
      AurSetProdutosLARGURA: TFloatField;
      AurSetProdutosCOMPRIMENTO: TIntegerField;
      AurSetProdutosPRECOCOMPRA: TCurrencyField;
      AurSetProdutosPRECOVENDA: TCurrencyField;
      AurSetProdutosFABRICANTEnome: TStringField;
      cxGridProdutosID: TcxGridDBColumn;
      cxGridProdutosFABRICANTEID: TcxGridDBColumn;
      cxGridProdutosNOME: TcxGridDBColumn;
      cxGridProdutosALTURA: TcxGridDBColumn;
      cxGridProdutosLARGURA: TcxGridDBColumn;
      cxGridProdutosCOMPRIMENTO: TcxGridDBColumn;
      cxGridProdutosPRECOCOMPRA: TcxGridDBColumn;
      cxGridProdutosPRECOVENDA: TcxGridDBColumn;
      cxGridProdutosFABRICANTEnome: TcxGridDBColumn;
      cxGridFabricanteID: TcxGridDBColumn;
      cxGridFabricanteNOME: TcxGridDBColumn;
      cxGridClientesID: TcxGridDBColumn;
      cxGridClientesDATANASCIMENTO: TcxGridDBColumn;
      cxGridClientesNOME: TcxGridDBColumn;
      cxGridClientesDOCUMENTO: TcxGridDBColumn;
      cxGridClientesTELEFONE: TcxGridDBColumn;
      Label13: TLabel;
      Label18: TLabel;
      edtLogradouroCliente: TEdit;
      edtReferenciaCliente: TEdit;
      ACBrEnterTab1: TACBrEnterTab;
      AurSetItens: TAureliusDataset;
      AurSetPedido: TAureliusDataset;
      btnPedido: TSpeedButton;
      TabPedido: TTabSheet;
      Panel3: TPanel;
      Memo2: TMemo;
      Label5: TLabel;
      edtNomeFabricante: TEdit;
      AurSetPedidoID: TIntegerField;
      AurSetPedidoDATAVENDA: TDateField;
      AurSetItensID: TIntegerField;
      AurSetItensQTDE: TIntegerField;
      AurSetItensVALORVENDA: TCurrencyField;
      DSPedido: TDataSource;
      DSItens: TDataSource;
      PagePedido: TPageControl;
      TabFiltroPedido: TTabSheet;
      TabDetalhePedido: TTabSheet;
      pnlGridPedido: TPanel;
      cxGrid4: TcxGrid;
      cxGridPedido: TcxGridDBTableView;
      cxGridLevel3: TcxGridLevel;
      pnlBototesFiltroPedido: TPanel;
      btnEditarPedido: TSpeedButton;
      btnExcluirPedido: TSpeedButton;
      btnInserirPedido: TSpeedButton;
      cxGridPedidoID: TcxGridDBColumn;
      cxGridPedidoDATAVENDA: TcxGridDBColumn;
      pnlPedido: TPanel;
      Label25: TLabel;
      Label26: TLabel;
      EdtFtPCliente: TEdit;
      DateFtPDataVenda: TcxDateEdit;
      lblClienteDtP: TLabel;
      Label28: TLabel;
      edtFtPVendedor: TEdit;
      Label29: TLabel;
      pnlBotoesDtP: TPanel;
      SpeedButton12: TSpeedButton;
      btnExcluirItens: TSpeedButton;
      btnInserirItens: TSpeedButton;
      pnlDetalhePedido: TPanel;
      GroupBox3: TGroupBox;
      Label30: TLabel;
      Label31: TLabel;
      SpeedButton15: TSpeedButton;
      lblCodProduto: TLabel;
      Label33: TLabel;
      edtProdutoDtP: TEdit;
      edtQtdDtP: TEdit;
      cxCurrValorVendaDtP: TcxCurrencyEdit;
      SpeedButton16: TSpeedButton;
      pnlGridDtP: TPanel;
      cxGridDtP: TcxGrid;
      cxGridItens: TcxGridDBTableView;
      cxGridItensID: TcxGridDBColumn;
      cxGridItensQTDE: TcxGridDBColumn;
      cxGridItensVALORVENDA: TcxGridDBColumn;
      cxGridLevel4: TcxGridLevel;
      btnSalvarPedido: TSpeedButton;
      SpeedButton1: TSpeedButton;
      Label22: TLabel;
      AurSetItensVRTOTAL: TCurrencyField;
      cxGridItensVRTOTAL: TcxGridDBColumn;
      txtVrTotal: TStaticText;
      Label21: TLabel;
      lblPedidoItens: TStaticText;
      AurSetItensPEDIDOid: TIntegerField;
      AurSetPedidoCLIENTEnome: TStringField;
      AurSetPedidoCLIENTEid: TIntegerField;
      cxGridPedidoCLIENTEnome: TcxGridDBColumn;
      cxGridPedidoCLIENTEid: TcxGridDBColumn;
      AurSetItensCODPRODUTOID: TIntegerField;
      cxGridItensCODPRODUTOID: TcxGridDBColumn;
      AurSetItensCODPEDIDOID: TIntegerField;
      AurSetItensCODPRDUTONOME: TStringField;
      cxGridItensCODPRODUTONOME: TcxGridDBColumn;
      VrTotalPedido: TLabel;
      lblVrTotalPedido: TStaticText;
      AurSetPedidoVENDEDORid: TIntegerField;
      AurSetPedidoVENDEDORnome: TStringField;
      lblVendedorPedido: TLabel;
      SpeedButton2: TSpeedButton;
      cxGridPedidoVENDEDORid: TcxGridDBColumn;
      cxGridPedidoVENDEDORnome: TcxGridDBColumn;
      Label34: TLabel;
      Panel1: TPanel;
      edtClientePesquisar: TEdit;
      Label23: TLabel;
      edtIDPesquisar: TEdit;
      Label24: TLabel;
      Label27: TLabel;
      Label32: TLabel;
      Label35: TLabel;
      dtInicioPesquisar: TcxDateEdit;
      dtFimPesquisar: TcxDateEdit;
      edtProdutoPesquisar: TEdit;
      Label36: TLabel;
      btnPesquisar: TButton;
      ActionList1: TActionList;
      SpeedButton3: TSpeedButton;
      pnlListagem: TPanel;
      lblListagem: TLabel;
      cmbListagem: TComboBox;
      Button1: TButton;
      btnSalvarListagem: TButton;
      Panel4: TPanel;
      btnDuplicarPedido: TSpeedButton;
      procedure btnClientesClick(Sender: TObject);
      procedure FormDestroy(Sender: TObject);
      procedure FormCreate(Sender: TObject);
      procedure btnCriarClick(Sender: TObject);
      procedure btnDuplicarPedidoClick(Sender: TObject);
      procedure btnEditarClick(Sender: TObject);
      procedure btnEditarPedidoClick(Sender: TObject);
      procedure btnExcluirClick(Sender: TObject);
      procedure btnExcluirItensClick(Sender: TObject);
      procedure btnExcluirPedidoClick(Sender: TObject);
      procedure btnFabricantesClick(Sender: TObject);
      procedure btnProdutosClick(Sender: TObject);
      procedure btnSalvarClick(Sender: TObject);
      procedure cxGridClientesCellDblClick(Sender: TcxCustomGridTableView;
         ACellViewInfo: TcxGridTableDataCellViewInfo; AButton: TMouseButton;
         AShift: TShiftState; var AHandled: Boolean);
      procedure cxGridFabricanteCellDblClick(Sender: TcxCustomGridTableView;
         ACellViewInfo: TcxGridTableDataCellViewInfo; AButton: TMouseButton;
         AShift: TShiftState; var AHandled: Boolean);
      procedure cxGridProdutosCellDblClick(Sender: TcxCustomGridTableView;
         ACellViewInfo: TcxGridTableDataCellViewInfo; AButton: TMouseButton;
         AShift: TShiftState; var AHandled: Boolean);
      procedure edtCEPClienteExit(Sender: TObject);
      procedure edtDocumentoExit(Sender: TObject);
      procedure edtFabricanteExit(Sender: TObject);
      procedure FormKeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
      procedure FormShow(Sender: TObject);
      procedure PagePedidoChange(Sender: TObject);
      procedure btnPedidoClick(Sender: TObject);
      procedure btnSalvarListagemClick(Sender: TObject);
      procedure Button1Click(Sender: TObject);
      procedure btnInserirItensClick(Sender: TObject);
      procedure SpeedButton15Click(Sender: TObject);
      procedure btnSalvarPedidoClick(Sender: TObject);
      procedure btnInserirPedidoClick(Sender: TObject);
      procedure btnPesquisarClick(Sender: TObject);
      procedure cxCurrValorVendaDtPExit(Sender: TObject);
      procedure cxCurrValorVendaDtPKeyUp(Sender: TObject; var Key: Word;
         Shift: TShiftState);
      procedure cxGridItensCellDblClick(Sender: TcxCustomGridTableView;
         ACellViewInfo: TcxGridTableDataCellViewInfo; AButton: TMouseButton;
         AShift: TShiftState; var AHandled: Boolean);
      procedure cxGridPedidoCellDblClick(Sender: TcxCustomGridTableView;
         ACellViewInfo: TcxGridTableDataCellViewInfo; AButton: TMouseButton;
         AShift: TShiftState; var AHandled: Boolean);
      procedure EdtFtPClienteExit(Sender: TObject);
      procedure edtFtPVendedorExit(Sender: TObject);
      procedure edtProdutoDtPExit(Sender: TObject);
      procedure edtQtdDtPKeyUp(Sender: TObject; var Key: Word;
         Shift: TShiftState);
      procedure PagePedidoChanging(Sender: TObject; var AllowChange: Boolean);
      procedure SpeedButton12Click(Sender: TObject);
      procedure SpeedButton16Click(Sender: TObject);
      procedure SpeedButton1Click(Sender: TObject);
      procedure SpeedButton2Click(Sender: TObject);
      procedure SpeedButton3Click(Sender: TObject);
   private
      Modo: String;
      FClientesLista: TList<TClientes>;
      FFabricantesLista: TList<TFabricantes>;
      FProdutosLista: TList<TProduto>;
      FPedidosLista: TList<TPedido>;
      FItensLista: TList<TItens>;
      Client: TXDataClient;
      GerarDataPedido: Boolean;
      procedure LiberarPaneis;
      procedure LimparCampos;
      procedure LimparCamposClientes;
      procedure LimparCamposFabricantes;
      procedure LimparCamposProdutos;
      procedure LimparCamposEndereco;
      procedure LimparCamposItens;
      procedure LimparCamposPedidos;
      procedure PuxarCampos;
      procedure PuxarCamposClientes;
      procedure PuxarCamposFabricantes;
      procedure PuxarCamposProdutos;
      procedure PuxarCamposEndereco;
      procedure PuxarCamposItens;
      procedure PuxarCamposPedidos;
      procedure Excluir;
      procedure ExcluirClientes;
      procedure ExcluirFabricantes;
      procedure ExcluirProdutos;
      procedure ExcluirPedidos;
      procedure ExcluirItens;
      procedure CarregarDados;
      procedure MoverTab(Tab: TTabSheet);
      procedure ManipularDados;
      procedure ManipularDadosProduto;
      procedure ManipularDadosFabricante;
      procedure ManipularDadosCliente;
      procedure ManipularDadosEndereco(Cliente: TClientes);
      procedure ManipularDadosPedidos;
      procedure ManipularDadosItens;
      procedure Validar;
      procedure ValidarProdutos;
      procedure ValidarClientes;
      procedure ValidarFabricantes;
      procedure ValidarCPFCPNJ;
      procedure ValidarPedidos;
      procedure validarItens;
      procedure CarregarDadosPessoas;
      procedure CarregarDadosProdutos;
      procedure CarregarDadosFabricantes;
      procedure CarregarDadosPedidos;
      procedure CarregarDadosItens;
      procedure MostrarListagem;
      procedure FecharListagem;
      procedure EditarItens;
      procedure CalcularVrTotalItens;
      procedure CalcularVrTotalDoPedido;
      procedure ClonarPedido(CodPedido: Integer);
      procedure ClonarItem(CodPedido: Integer; CodPedidoNovo: TPedido);
   public
      { Public declarations }
   end;

const
   _ServerHTTPs = 'http://localhost:2001/tms/xdata/';

var
   FormMain: TFormMain;

implementation

uses uFuncoes;

{$R *.dfm}

procedure TFormMain.btnClientesClick(Sender: TObject);
begin
   MoverTab(TabClientes);
end;

procedure TFormMain.FormDestroy(Sender: TObject);
begin
   try
      if Assigned(FClientesLista) then
         FreeAndNil(FClientesLista);
      if Assigned(FFabricantesLista) then
         FreeAndNil(FFabricantesLista);
      if Assigned(FProdutosLista) then
         FreeAndNil(FProdutosLista);
      if Assigned(FPedidosLista) then
         FreeAndNil(FPedidosLista);
      if Assigned(FItensLista) then
         FreeAndNil(FItensLista);

      if Assigned(Client) then
         FreeAndNil(Client);
   except
      on E: Exception do
         ShowMessage(E.Message);
   end;
end;

procedure TFormMain.LiberarPaneis;
begin
   try
      pnlProduto.Visible := False;
      pnlFabricante.Visible := False;
      pnlCliente.Visible := False;

      pnlProduto.Enabled := False;
      pnlFabricante.Enabled := False;
      pnlCliente.Enabled := False;

      pnlBotoesCliente.Enabled := True;
      pnlGridCliente.Enabled := True;

      pnlBotoesFabricante.Enabled := True;
      pnlGridFabricante.Enabled := True;

      pNlBotoesProdutos.Enabled := True;
      pnlGridProdutos.Enabled := True;

      pnlBototesFiltroPedido.Enabled := True;
      pnlGridPedido.Enabled := True;

      if ((PageControl1.ActivePage = TabClientes) and
         ((Modo = 'Inserir') or (Modo = 'Editar') or (Modo = 'Mostrar PNL')))
      then
      begin
         pnlCliente.Visible := True;
         if ((Modo = 'Inserir') or (Modo = 'Editar')) then
         begin
            pnlCliente.Enabled := True;
            pnlBotoesCliente.Enabled := False;
            pnlGridCliente.Enabled := False;
         end;

      end
      else if ((PageControl1.ActivePage = TabFabricantes) and
         ((Modo = 'Inserir') or (Modo = 'Editar') or (Modo = 'Mostrar PNL')))
      then
      begin
         pnlFabricante.Visible := True;
         if ((Modo = 'Inserir') or (Modo = 'Editar')) then
         begin
            pnlFabricante.Enabled := True;
            pnlBotoesFabricante.Enabled := False;
            pnlGridFabricante.Enabled := False;
         end;
      end
      else if ((PageControl1.ActivePage = TabProdutos) and
         ((Modo = 'Inserir') or (Modo = 'Editar') or (Modo = 'Mostrar PNL')))
      then
      begin
         pnlProduto.Visible := True;
         if ((Modo = 'Inserir') or (Modo = 'Editar')) then
         begin
            pnlProduto.Enabled := True;
            pNlBotoesProdutos.Enabled := False;
            pnlGridProdutos.Enabled := False;
         end;
      end
   except
      on E: Exception do
         raise
   end;
end;

procedure TFormMain.LimparCampos;
begin
   try
      case PageControl1.ActivePage.Tag of
         0:
            LimparCamposClientes;
         1:
            LimparCamposFabricantes;
         2:
            LimparCamposProdutos;
         3:
            if PagePedido.ActivePage.Tag = 0 then
               LimparCamposPedidos;
      else
         LimparCamposItens;
      end;
   except
      on E: Exception do
         raise;
   end;
end;

procedure TFormMain.LimparCamposClientes;
begin
   try
      edtNomeCliente.Clear;
      edtTelefone.Clear;
      edtDataNascimento.Clear;
      edtDocumento.Clear;
      edtDocumento.Color := clWhite;

      LimparCamposEndereco;
   except
      on E: Exception do
         raise;
   end;
end;

procedure TFormMain.LimparCamposEndereco;
begin
   try
      edtLogradouroCliente.Clear;
      edtBairroCliente.Clear;
      edtCidadeCliente.Clear;
      cmbEstado.ItemIndex := -1;
      edtCEPCliente.Clear;
      edtReferenciaCliente.Clear;
      edtNumeroCliente.Clear;
   except
      on E: Exception do
         raise
   end;
end;

procedure TFormMain.LimparCamposFabricantes;
begin
   try
      edtNomeFabricante.Clear;
   except
      on E: Exception do
         raise
   end;
end;

procedure TFormMain.LimparCamposItens;
begin
   try
      edtProdutoDtP.Clear;
      edtQtdDtP.Clear;
      cxCurrValorVendaDtP.Clear;
      lblCodProduto.Caption := '';
      txtVrTotal.Caption := '';
      edtProdutoDtP.Color := clWhite;
      lblCodProduto.Font.Color := clBlack;
   except
      on E: Exception do
         raise
   end;
end;

procedure TFormMain.LimparCamposPedidos;
begin
   try
      EdtFtPCliente.Clear;
      edtFtPVendedor.Clear;
      DateFtPDataVenda.Clear;
      lblClienteDtP.Caption := '';
      lblPedidoItens.Caption := '';
      lblVendedorPedido.Caption := '';
      lblVrTotalPedido.Caption := '';
      EdtFtPCliente.Color := clWhite;
      lblClienteDtP.Font.Color := clBlack;
      edtFtPVendedor.Color := clWhite;
      lblVendedorPedido.Font.Color := clBlack;
      AurSetItens.Close;
   except
      on E: Exception do
         raise
   end;
end;

procedure TFormMain.LimparCamposProdutos;
begin
   try
      edtFabricante.Clear;
      edtNomeProduto.Clear;
      edtAltura.Clear;
      edtLargura.Clear;
      edtComprimento.Clear;
      edtPrecoVenda.Clear;
      edtPrecoCompra.Clear;
      lblFabricante.Caption := '';
      edtFabricante.Color := clWhite;
   except
      on E: Exception do
         raise;
   end;
end;

procedure TFormMain.MostrarListagem;
begin
   TabDetalhePedido.Enabled := False;
   pnlListagem.Top := ((FormMain.Height - pnlListagem.Height) div 2);
   pnlListagem.Left := ((FormMain.Width - pnlListagem.Width) div 2);
end;

procedure TFormMain.MoverTab(Tab: TTabSheet);
var
   i: Integer;
begin
   try
      GerarDataPedido := True;
      Modo := '';
      PageControl1.ActivePage := Tab;
      Tab.PageIndex := 0;
      Tab.TabVisible := True;
      for i := 1 to PageControl1.PageCount - 1 do
         PageControl1.Pages[i].TabVisible := False;
      CarregarDados;
      LimparCampos;
      LiberarPaneis;
   except
      on E: Exception do
         raise Exception.Create(E.Message);
   end;
end;

procedure TFormMain.PuxarCampos;
begin
   try
      case PageControl1.ActivePage.Tag of
         0:
            PuxarCamposClientes;
         1:
            PuxarCamposFabricantes;
         2:
            PuxarCamposProdutos;
      end;
   except
      on E: Exception do
         raise;
   end;
end;

procedure TFormMain.PuxarCamposClientes;
begin
   try
      edtNomeCliente.Text := AurSetClientes.Current<TClientes>.NOME;
      edtTelefone.Text := AurSetClientes.Current<TClientes>.TELEFONE;
      edtDataNascimento.Date := AurSetClientes.Current<TClientes>.
         DATANASCIMENTO;
      edtDocumento.Text := AurSetClientes.Current<TClientes>.DOCUMENTO;
      PuxarCamposEndereco;
   except
      on E: Exception do
         raise;
   end;
end;

procedure TFormMain.PuxarCamposPedidos;
var
   Clientes: TList<TClientes>;
   Cliente: TClientes;
   Vendedores: TList<TClientes>;
   Vendedor: TClientes;
begin
   try
      Clientes := nil;
      Vendedores := nil;
      try
         lblPedidoItens.Caption := AurSetPedido.Current<TPedido>.Id.ToString;
         EdtFtPCliente.Text := AurSetPedido.Current<TPedido>.Cliente.
            Id.ToString;

         if Assigned(AurSetPedido.Current<TPedido>.Vendedor) then
            edtFtPVendedor.Text := AurSetPedido.Current<TPedido>.Vendedor.
               Id.ToString;
         DateFtPDataVenda.Date := AurSetPedido.Current<TPedido>.DATAVENDA;

         Clientes := Client.List<TClientes>(Format('$filter=(ID eq %s)',
            [EdtFtPCliente.Text]));
         Cliente := Clientes[0];
         lblClienteDtP.Caption := Cliente.NOME;

         if Assigned(AurSetPedido.Current<TPedido>.Vendedor) then
         begin
            Vendedores := Client.List<TClientes>(Format('$filter=(ID eq %s)',
               [edtFtPVendedor.Text]));
            Vendedor := Vendedores[0];
            lblVendedorPedido.Caption := Vendedor.NOME;
         end
         else
         begin
            lblVendedorPedido.Caption := '';
         end;

      except
         on E: Exception do
            raise;
      end;
   finally
      if Assigned(Clientes) then
         FreeAndNil(Clientes);
      if Assigned(Vendedores) then
         FreeAndNil(Vendedores);
   end;
end;

procedure TFormMain.PuxarCamposEndereco;
var
   Engine: IMyService;
   Endereco: TEndereco;
   Enderecos: TList<TEndereco>;
begin
   try
      try
         Engine := nil;

         Enderecos := nil;
         Engine := Client.Service<IMyService>;
         Enderecos := Client.List<TEndereco>(Format('$filter=(CLIENTES eq %s)',
            [AurSetClientesID.AsString]));
         if not(Assigned(Enderecos) and (Enderecos.Count > 0)) then
         begin
            LimparCamposEndereco;
            exit;
         end;

         Endereco := Enderecos[0];
         edtLogradouroCliente.Text := Endereco.LOGRADOURO;
         edtBairroCliente.Text := Endereco.BAIRRO;
         edtCidadeCliente.Text := Endereco.CIDADE;
         cmbEstado.ItemIndex := Endereco.UF;
         edtCEPCliente.Text := Endereco.CEP;
         edtReferenciaCliente.Text := Endereco.REFERENCIA;
         edtNumeroCliente.Text := Endereco.NUMERO.ToString;
      except
         on E: Exception do
            raise;
      end;
   finally
      Engine := nil;
      if Assigned(Enderecos) then
         FreeAndNil(Enderecos);
   end;
end;

procedure TFormMain.PuxarCamposFabricantes;
begin
   try
      edtNomeFabricante.Text := AurSetFabricantes.Current<TFabricantes>.NOME;
   except
      on E: Exception do
         raise;
   end
end;

procedure TFormMain.PuxarCamposItens;
var
   Produtos: TList<TProduto>;
   Produto: TProduto;
begin
   try
      Produtos := nil;
      try
         Produtos := Client.List<TProduto>(Format('$filter=(ID eq %s)',
            [AurSetItens.Current<TItens>.CODPRODUTO.Id.ToString]));
         Produto := Produtos[0];

         edtProdutoDtP.Text := AurSetItens.Current<TItens>.CODPRODUTO.
            Id.ToString;
         cxCurrValorVendaDtP.Value := AurSetItens.Current<TItens>.VALORVENDA;
         lblCodProduto.Caption := Produto.NOME;
         edtQtdDtP.Text := AurSetItens.Current<TItens>.QTDE.ToString;
         txtVrTotal.Caption := FormatCurr('"R$ " #,##0.00',
            AurSetItens.Current<TItens>.VRTOTAL);
      except
         on E: Exception do
            raise
      end;
   finally
      if Assigned(Produtos) then
         FreeAndNil(Produtos);
   end;
end;

procedure TFormMain.PuxarCamposProdutos;
begin
   try
      lblPedidoItens.Caption := AurSetPedido.Current<TPedido>.Id.ToString;
      edtFabricante.Text := IntToStr(AurSetProdutosFABRICANTEID.AsInteger);
      edtNomeProduto.Text := AurSetProdutos.Current<TProduto>.NOME;
      edtAltura.Text := AurSetProdutos.Current<TProduto>.ALTURA.ToString;
      edtLargura.Text := AurSetProdutos.Current<TProduto>.LARGURA.ToString;
      edtComprimento.Text := AurSetProdutos.Current<TProduto>.
         COMPRIMENTO.ToString;
      edtPrecoVenda.Value := AurSetProdutos.Current<TProduto>.PRECOCOMPRA;
      edtPrecoCompra.Value := AurSetProdutos.Current<TProduto>.PRECOCOMPRA;
      lblFabricante.Caption := AurSetProdutosFABRICANTEnome.AsString;
   except
      on E: Exception do
         raise
   end;
end;

procedure TFormMain.Validar;
begin
   try
      case PageControl1.ActivePage.Tag of
         0:
            ValidarClientes;
         1:
            ValidarFabricantes;
         2:
            ValidarProdutos;
      end;
   except
      on E: Exception do
         raise Exception.Create(E.Message);
   end;
end;

procedure TFormMain.ValidarClientes;
begin
   try
      if Trim(edtNomeCliente.Text) = '' then
         raise Exception.Create('Preencher o campo NOME!');

      if Trim(edtTelefone.Text) = '' then
         raise Exception.Create('Preencher o campo TELEFONE!');

      if Trim(edtDocumento.Text) = '' then
         raise Exception.Create('Preencher o campo DOCUMENTO!');

      if edtDataNascimento.Date = 0 then
         raise Exception.Create('Preencher o campo de DATA DE NASCIMENTO!');

      if Trim(edtLogradouroCliente.Text) = '' then
         raise Exception.Create('Preencher o campo LOGRADOURO!');

      if Trim(edtBairroCliente.Text) = '' then
         raise Exception.Create('Preencher o campo BAIRRO!');

      if Trim(edtCidadeCliente.Text) = '' then
         raise Exception.Create('Preencher o campo CIDADE!');

      if edtCEPCliente.Color = clRed then
         raise Exception.Create('CEP Inválido!');

      if Trim(edtCEPCliente.Text) = '' then
         raise Exception.Create('Preencher o campo CEP!');

      if Trim(edtReferenciaCliente.Text) = '' then
         raise Exception.Create('Preencher o campo REFERÊNCIA!');

      if Trim(edtNumeroCliente.Text) = '' then
         raise Exception.Create('Preencher o campo NUMERO!');

      if cmbEstado.ItemHeight = -1 then
         raise Exception.Create('Preencher o campo de ESTADO');

      if ((edtDocumento.Color = clRed) OR (Trim(edtDocumento.Text) = '')) then
         raise Exception.Create('Preencha o campo de Documento corretamente!');

      ValidarCPFCPNJ;
   except
      on E: Exception do
         raise;
   end;
end;

procedure TFormMain.ValidarCPFCPNJ;
begin
   try
      if Length(edtDocumento.Text) = 18 then
      begin
         if TFuncao.IsCNPJ(edtDocumento.Text) = False then
            raise Exception.Create('CNPJ INVÁLIDO!');
      end
      else if Length(edtDocumento.Text) = 14 then
      begin
         if TFuncao.IsCPF(edtDocumento.Text) = False then
            raise Exception.Create('CPF INVÁLIDO');
      end;
   except
      on E: Exception do
         raise;
   end;
end;

procedure TFormMain.ValidarFabricantes;
begin
   try
      if (Trim(edtNomeFabricante.Text) = '') then
         raise Exception.Create('Fabricante inválido!');
   except
      on E: Exception do
         raise;
   end;

end;

procedure TFormMain.validarItens;
begin
   try
      if Trim(edtProdutoDtP.Text) = '' then
         raise Exception.Create('Preencha o campo de Produto!');

      if Trim(cxCurrValorVendaDtP.Text) = '' then
         raise Exception.Create('Preencha o campo de Valor de Venda!');

      if Trim(edtQtdDtP.Text) = '' then
         raise Exception.Create('Preencha o campo de Quantidade!');

      if StrToInt(edtQtdDtP.Text) < 0 then
         raise Exception.Create('O campo de quantidade não pode ser negativo!');

      if edtProdutoDtP.Color = clRed then
         raise Exception.Create('Campo de Produto inválido!');
   except
      on E: Exception do
         raise;
   end;
end;

procedure TFormMain.ValidarPedidos;
begin
   try
      if Trim(EdtFtPCliente.Text) = '' then
         raise Exception.Create('Preencha o campo de Cliente');

      if DateFtPDataVenda.Date < Date then
         raise Exception.Create('Campo de Data inválido!');

      if Trim(edtFtPVendedor.Text) = '' then
         raise Exception.Create('Preencha o campo de vendedor!');
   except
      on E: Exception do
         raise;
   end;
end;

procedure TFormMain.ValidarProdutos;
begin
   try
      if Trim(edtFabricante.Text) = '' then
         raise Exception.Create('Preencha o campo de Fabricantes!');

      if Trim(edtNomeProduto.Text) = '' then
         raise Exception.Create('Preencha o campo de NOME!');

      if Trim(edtAltura.Text) = '' then
         raise Exception.Create('Preencha o campo de ALTURA!');

      if Trim(edtLargura.Text) = '' then
         raise Exception.Create('Preencha o campo de LARGURA!');

      if Trim(edtComprimento.Text) = '' then
         raise Exception.Create('Preencha o campo de COMPRIMENTO!');

      if (edtPrecoVenda.Value <= 0) then
         raise Exception.Create('Campo de Preço de Venda Inválido!');

      if (edtPrecoCompra.Value <= 0) then
         raise Exception.Create('Campo de Preço de compra Inválido!');

      if (edtFabricante.Color = clRed) then
         raise Exception.Create('Fabricante inválido!');
   except
      on E: Exception do
         raise;
   end;
end;

procedure TFormMain.FecharListagem;
begin
   TabDetalhePedido.Enabled := True;
   edtProdutoDtP.Color := clWhite;
   lblCodProduto.Font.Color := 0;
   pnlListagem.Top := 2000;
end;

procedure TFormMain.FormCreate(Sender: TObject);
begin
   try
      GerarDataPedido := True;
      Client := TXDataClient.Create;
      Client.Uri := _ServerHTTPs;
      CarregarDados;
   except
      on E: Exception do
         ShowMessage(E.Message);
   end;
end;

procedure TFormMain.btnCriarClick(Sender: TObject);
begin
   Modo := 'Inserir';
   LiberarPaneis;
   LimparCampos;
end;

procedure TFormMain.btnDuplicarPedidoClick(Sender: TObject);
var
   IDPedido: Integer;
begin
   if not(MessageBox(Handle, 'Você deseja Clonar', 'Clonar',
         MB_YESNO + MB_ICONQUESTION) = ID_YES) then
         exit;

   if Modo = 'Inserir' then
   begin
      ShowMessage('Você não pode clonar pois está inserindo!');
      exit;
   end;

   try
      IDPedido := StrToInt(lblPedidoItens.Caption);
      ClonarPedido(IDPedido);
   except
      on E: Exception do
         ShowMessage(E.Message);
   end;
end;

procedure TFormMain.btnEditarClick(Sender: TObject);
begin
   Modo := 'Editar';
   LiberarPaneis;
   LimparCampos;
   PuxarCampos;
end;

procedure TFormMain.btnEditarPedidoClick(Sender: TObject);
begin
   Modo := 'Editar';
   PagePedido.ActivePageIndex := 1;
   pnlPedido.Enabled := True;
   pnlBotoesDtP.Enabled := False;
   pnlDetalhePedido.Visible := False;

   LimparCamposPedidos;
   PuxarCamposPedidos;
end;

procedure TFormMain.btnExcluirClick(Sender: TObject);
begin
   try
      if not(MessageBox(Handle, 'Você deseja excluir?', 'Excluir',
         MB_YESNO + MB_ICONQUESTION) = ID_YES) then
         exit;

      Modo := 'Excluir';
      LiberarPaneis;
      Excluir;
      CarregarDados;
      ShowMessage('Exclusão realizada com sucesso!');
   except
      on E: Exception do
         ShowMessage(E.Message);
   end;
end;

procedure TFormMain.btnExcluirItensClick(Sender: TObject);
var
   Item: TItens;
begin
   if AurSetItens.IsEmpty then
   begin
      ShowMessage('Selecione um item para fazer a exclusão!');
      abort;
   end;

   try
      if not(MessageBox(Handle, 'Você deseja excluir?', 'Excluir',
         MB_YESNO + MB_ICONQUESTION) = ID_YES) then
         exit;

      Item := Client.Get<TItens>(AurSetItens.Current<TItens>.Id);
      Client.Delete(Item);
      CarregarDadosItens;
      ShowMessage('Exclusão realizada com sucesso!');
   except
      on E: Exception do
         ShowMessage(E.Message);
   end;
end;

procedure TFormMain.btnExcluirPedidoClick(Sender: TObject);
var
   Pedido: TPedido;
   Itens: TList<TItens>;
begin
   if not(MessageBox(Handle, 'Você deseja excluir?', 'Excluir',
      MB_YESNO + MB_ICONQUESTION) = ID_YES) then
      exit;

   Itens := nil;
   try
      try
         Itens := Client.List<TItens>(Format('$filter=(CODPEDIDO eq %s)',
            [AurSetPedido.Current<TPedido>.Id.ToString]));

         if Itens.Count > 0 then
            raise Exception.Create
               ('Não é possível excluir um Pedido com um item vinculado a ele!');

         Pedido := Client.Get<TPedido>(AurSetPedido.Current<TPedido>.Id);
         Client.Delete(Pedido);

         CarregarDadosPedidos;

         ShowMessage('Exclusão realizada com sucesso!');
      except
         on E: Exception do
            ShowMessage(E.Message);
      end;
   finally
      if Assigned(Itens) then
         FreeAndNil(Itens);
   end;
end;

procedure TFormMain.btnFabricantesClick(Sender: TObject);
begin
   MoverTab(TabFabricantes);
end;

procedure TFormMain.btnProdutosClick(Sender: TObject);
begin
   MoverTab(TabProdutos);
end;

procedure TFormMain.btnSalvarClick(Sender: TObject);

begin
   if not(MessageBox(Handle, 'Você deseja salvar?', 'Salvar',
      MB_YESNO + MB_ICONQUESTION) = ID_YES) then
      exit;

   if edtDocumento.Focused then
      Self.SelectNext(TCustomEdit(Sender), True, True);

   if edtFabricante.Focused then
      Self.SelectNext(TCustomEdit(Sender), True, True);

   try
      Validar;
      ManipularDados;
      CarregarDados;
      LimparCampos;
      Modo := '';
      LiberarPaneis;
      ShowMessage('Salvo com Sucesso!');
   except
      on E: Exception do
         ShowMessage(E.Message);
   end;
end;

procedure TFormMain.CalcularVrTotalDoPedido;
var
   VrUnit, Total: Currency;
begin
   Total := 0;
   AurSetItens.First;
   while not(AurSetItens.Eof) do
   begin
      VrUnit := AurSetItensVRTOTAL.AsCurrency;
      Total := Total + VrUnit;
      AurSetItens.Next;
   end;
   lblVrTotalPedido.Caption := FormatCurr('"R$ " #,##0.00', Total)
end;

procedure TFormMain.CalcularVrTotalItens;
var
   Qtd: Double;
   VrUnit, Total: Currency;
begin
   Qtd := StrToFloatDef(Trim(edtQtdDtP.Text), 0);
   VrUnit := cxCurrValorVendaDtP.Value;
   Total := Qtd * VrUnit;
   txtVrTotal.Caption := FormatCurr('"R$ " #,##0.00', Total)
end;

procedure TFormMain.CarregarDados;
begin
   try
      case PageControl1.ActivePage.Tag of
         0:
            CarregarDadosPessoas;
         1:
            CarregarDadosFabricantes;
         2:
            CarregarDadosProdutos;
         3:
            if Tag = 0 then
               CarregarDadosPedidos;
      else
         if Tag = 1 then
            CarregarDadosItens;
      end;
   except
      on E: Exception do
         raise;
   end;
end;

procedure TFormMain.cxGridClientesCellDblClick(Sender: TcxCustomGridTableView;
   ACellViewInfo: TcxGridTableDataCellViewInfo; AButton: TMouseButton;
   AShift: TShiftState; var AHandled: Boolean);
begin
   try
      Modo := 'Editar';
      LiberarPaneis;
      PuxarCampos;
   except
      on E: Exception do
         raise;
   end;
end;

procedure TFormMain.cxGridFabricanteCellDblClick(Sender: TcxCustomGridTableView;
   ACellViewInfo: TcxGridTableDataCellViewInfo; AButton: TMouseButton;
   AShift: TShiftState; var AHandled: Boolean);
begin
   try
      Modo := 'Editar';
      LiberarPaneis;
      PuxarCampos;
   except
      on E: Exception do
         raise;
   end;
end;

procedure TFormMain.cxGridProdutosCellDblClick(Sender: TcxCustomGridTableView;
   ACellViewInfo: TcxGridTableDataCellViewInfo; AButton: TMouseButton;
   AShift: TShiftState; var AHandled: Boolean);
begin
   try
      Modo := 'Editar';
      LiberarPaneis;
      PuxarCampos;
   except
      on E: Exception do
         raise;
   end;
end;

procedure TFormMain.EditarItens;
begin
   Modo := 'Editar';
   pnlPedido.Enabled := False;
   pnlBotoesDtP.Enabled := False;
   pnlDetalhePedido.Visible := True;

   LimparCamposItens;
   PuxarCamposItens;
end;

procedure TFormMain.edtCEPClienteExit(Sender: TObject);
var
   myOBJ: TJSONObject;
   Http: TNetHTTPClient;
   Response: IHTTPResponse;
   JSONText, UF: string;
begin
   myOBJ := nil;
   Http := nil;
   try
      Http := TNetHTTPClient.Create(nil);

      Response := Http.Get('http://viacep.com.br/ws/' + edtCEPCliente.Text +
         '/json/');

      if ((Response.StatusCode <> 200) or (Length(edtCEPCliente.Text) < 8)) then
      begin
         ShowMessage('CEP Inválido!');
         edtCEPCliente.Color := clRed;
         exit;
      end;
      edtCEPCliente.Color := clWhite;

      JSONText := Response.ContentAsString();

      myOBJ := TJSONObject.ParseJSONValue(JSONText) as TJSONObject;

      if Trim(edtLogradouroCliente.Text) = '' then
         edtLogradouroCliente.Text := myOBJ.GetValue('logradouro').Value;

      if Trim(edtBairroCliente.Text) = '' then
         edtBairroCliente.Text := myOBJ.GetValue('bairro').Value;

      if Trim(edtCidadeCliente.Text) = '' then
         edtCidadeCliente.Text := myOBJ.GetValue('localidade').Value;

      if cmbEstado.ItemIndex = -1 then
      begin
         UF := myOBJ.GetValue('uf').Value;
         cmbEstado.ItemIndex := cmbEstado.Items.IndexOf(UF);
      end;
   finally
      if Assigned(myOBJ) then
         myOBJ.Free;
      if Assigned(Http) then
         Http.Free;
   end;
end;

procedure TFormMain.edtDocumentoExit(Sender: TObject);
begin
   if Length(edtDocumento.Text) = 14 then
      edtDocumento.Text := TFuncao.FormataCNPJ(edtDocumento.Text)
   else if Length(edtDocumento.Text) = 11 then
      edtDocumento.Text := TFuncao.FormataCPF(edtDocumento.Text)
   else
   begin
      edtDocumento.Color := clRed;
      exit;
   end;

   edtDocumento.Color := clWhite;
end;

procedure TFormMain.edtFabricanteExit(Sender: TObject);
var
   Fabricante: TFabricantes;
begin
   try
      Fabricante := Client.Get<TFabricantes>(StrToInt(edtFabricante.Text));
      if not Assigned(Fabricante) then
      begin
         edtFabricante.Color := clRed;
         with lblFabricante do
         begin
            Font.Color := clRed;
            Caption := 'FABRICANTE NÃO CADASTRADO!';
         end;
      end
      else
      begin
         edtFabricante.Color := clWhite;
         with lblFabricante do
         begin
            Font.Color := clBlack;
            Caption := Fabricante.NOME;
         end;
      end;
   except
      on E: Exception do
         raise;
   end;
end;

procedure TFormMain.Excluir;
begin
   try
      case PageControl1.ActivePage.Tag of
         0:
            ExcluirClientes;
         1:
            ExcluirFabricantes;
         2:
            ExcluirProdutos;
         3:
            if Tag = 0 then
               ExcluirPedidos;
      else
         if Tag = 1 then
            ExcluirItens;
      end;
   except
      on E: Exception do
         ShowMessage(E.Message);
   end;
end;

procedure TFormMain.ExcluirClientes;
var
   Cliente: TClientes;

begin
   try
      Cliente := Client.Get<TClientes>(AurSetClientes.Current<TClientes>.Id);
      Client.Delete(Cliente);
   except
      on E: Exception do
         raise
   end;
end;

procedure TFormMain.ExcluirFabricantes;
var
   Fabricante: TFabricantes;
   Produtos: TList<TProduto>;
begin
   try

      try
         Fabricante := Client.Get<TFabricantes>
            (AurSetFabricantes.Current<TFabricantes>.Id);

         Produtos := Client.List<TProduto>(Format('$filter=(FABRICANTE eq %s)',
            [Fabricante.Id.ToString]));

         if (Assigned(Produtos) and (Produtos.Count > 0)) then
            raise Exception.Create
               ('Existe um produto cadastrado vinculado a esse fabricante!');

         Client.Delete(Fabricante);
      except
         on E: Exception do
            raise;
      end;
   finally
      if Assigned(Produtos) then
         FreeAndNil(Produtos);
   end;
end;

procedure TFormMain.ExcluirItens;
var
   Itens: TItens;
begin
   try
      Itens := Client.Get<TItens>(AurSetPedido.FieldByName('ID').AsInteger);
      Client.Delete(Itens);
   except
      on E: Exception do
         raise
   end;
end;

procedure TFormMain.ExcluirPedidos;
var
   Pedido: TPedido;
   Item: TList<TItens>;
begin
   try
      Item := nil;
      try
         Pedido := Client.Get<TPedido>(AurSetPedido.FieldByName('ID')
            .AsInteger);

         Item := Client.List<TItens>(Format('$filter=(CODPEDIDO eq %s)',
            [Pedido.Id.ToString]));

         if (Assigned(Item) and (Item.Count > 0)) then
            raise Exception.Create
               ('Existe um ITEM cadastrado vinculado a esse Pedido!');

         Client.Delete(Pedido);
      except
         on E: Exception do
            raise
      end;
   finally
      if Assigned(Item) then
         FreeAndNil(Item);
   end;
end;

procedure TFormMain.ExcluirProdutos;
var
   Produto: TProduto;
begin
   try
      Produto := Client.Get<TProduto>(AurSetProdutos.FieldByName('ID')
         .AsInteger);
      Client.Delete(Produto);
   except
      on E: Exception do
         raise
   end;
end;

procedure TFormMain.FormShow(Sender: TObject);
begin
   PageControl1.ActivePage := TabClientes;
   btnClientesClick(nil);
end;

procedure TFormMain.CarregarDadosFabricantes;
begin
   try
      if Assigned(FFabricantesLista) then
         FreeAndNil(FFabricantesLista);

      AurSetFabricantes.Close;
      FFabricantesLista := Client.List<TFabricantes>('$orderby=ID asc');;
      AurSetFabricantes.SetSourceList(FFabricantesLista);
      AurSetFabricantes.Open;
   except
      on E: Exception do
         raise;
   end
end;

procedure TFormMain.CarregarDadosItens;
begin
   try
      if Assigned(FItensLista) then
         FreeAndNil(FItensLista);

      AurSetItens.Close;
      FItensLista := Client.List<TItens>
         (Format('$filter=(CODPEDIDO eq %s)&$orderby=ID asc',
         [lblPedidoItens.Caption]));
      AurSetItens.SetSourceList(FItensLista);
      AurSetItens.Open;

      CalcularVrTotalDoPedido;
   except
      on E: Exception do
         raise;
   end
end;

procedure TFormMain.CarregarDadosPedidos;
var
   Engine: IMyService;
   ParametroDTO: TPedidoTDO;
begin
   ParametroDTO := TPedidoTDO.Create;
   try
      try
         if (PageControl1.ActivePage = TabPedido) and (GerarDataPedido) then
         begin
            dtInicioPesquisar.Date := Date - 30;
            dtFimPesquisar.Date := Date + 30;
         end;

         if ((dtInicioPesquisar.Date = 0) or (Trim(dtInicioPesquisar.Text) = '')
            or (dtFimPesquisar.Date = 0) or (Trim(dtFimPesquisar.Text) = ''))
         then
            raise Exception.Create
               ('Preencha o campo de data início ou data fim!');

         Engine := Client.Service<IMyService>;

         ParametroDTO.Produto := StrToIntDef(edtProdutoPesquisar.Text, 0);
         ParametroDTO.Cliente := edtClientePesquisar.Text;
         ParametroDTO.dtInicio := dtInicioPesquisar.Date;
         ParametroDTO.dtFim := dtFimPesquisar.Date;
         ParametroDTO.Id := StrToIntDef(edtIDPesquisar.Text, 0);

         if Assigned(FPedidosLista) then
            FreeAndNil(FPedidosLista);

         FPedidosLista := Engine.FiltrarPedidos(ParametroDTO);

         AurSetPedido.Close;
         AurSetPedido.SetSourceList(FPedidosLista);
         AurSetPedido.Open;
      except
         on E: Exception do
            raise;
      end;
   finally
      if Assigned(Engine) then
         Engine := nil;
      if Assigned(ParametroDTO) then
         ParametroDTO.Free;
   end;
end;

procedure TFormMain.CarregarDadosPessoas;
begin
   try
      if Assigned(FClientesLista) then
         FreeAndNil(FClientesLista);

      AurSetClientes.Close;
      FClientesLista := Client.List<TClientes>('$orderby=ID asc');
      AurSetClientes.SetSourceList(FClientesLista);
      AurSetClientes.Open;
   except
      on E: Exception do
         raise;
   end;
end;

procedure TFormMain.CarregarDadosProdutos;
begin
   try
      if Assigned(FProdutosLista) then
         FreeAndNil(FProdutosLista);

      AurSetProdutos.Close;
      FProdutosLista := Client.List<TProduto>('$orderby=ID asc');;
      AurSetProdutos.SetSourceList(FProdutosLista);
      AurSetProdutos.Open;
   except
      on E: Exception do
         raise;
   end;
end;

procedure TFormMain.ClonarPedido(CodPedido: Integer);
var
   Pedido: TPedido;
   PedidoNovo: TPedido;
begin
   PedidoNovo := nil;
   try
      Pedido := Client.Get<TPedido>(CodPedido);
      PedidoNovo := TPedido.Create;
      PedidoNovo.Cliente := Pedido.Cliente;
      PedidoNovo.DATAVENDA := Pedido.DATAVENDA;
      PedidoNovo.Vendedor := Pedido.Vendedor;
      Client.Post(PedidoNovo);
      ClonarItem(CodPedido, PedidoNovo);
      ShowMessage('Pedido novo gerado com sucesso, Novo ID: ' +
         PedidoNovo.Id.ToString);
      CarregarDadosPedidos;
   finally
      if Assigned(PedidoNovo) then
         PedidoNovo.Free;
   end;
end;

procedure TFormMain.FormKeyDown(Sender: TObject; var Key: Word;
   Shift: TShiftState);
begin
   if Key = VK_ESCAPE then
   begin
      if PagePedido.ActivePage = TabDetalhePedido then
      begin
         if pnlDetalhePedido.Visible = False then
         begin
            PagePedido.ActivePageIndex := 0;
            if pnlListagem.Top < 2000 then
               pnlListagem.Top := 2000;
         end
         else if (pnlDetalhePedido.Visible) then
         begin
            if pnlListagem.Top < 2000 then
               pnlListagem.Top := 2000;

            pnlDetalhePedido.Visible := False;
            pnlBotoesDtP.Enabled := True;
            pnlBotoesMenu.Enabled := True;
         end;
         TabDetalhePedido.Enabled := True;
      end
      else
      begin
         Modo := 'Fechar PNL';
         LiberarPaneis;
      end;
   end;
end;

procedure TFormMain.ManipularDados;
begin
   try
      if (PageControl1.ActivePage = TabClientes) then
         ManipularDadosCliente
      else if PageControl1.ActivePage = TabFabricantes then
         ManipularDadosFabricante
      else if PageControl1.ActivePage = TabProdutos then
         ManipularDadosProduto;
   except
      on E: Exception do
         raise
   end;
end;

procedure TFormMain.ManipularDadosCliente;
var
   Cliente: TObject;
begin
   try
      try
         if Modo = 'Inserir' then
            Cliente := TClientes.Create
         else
            Cliente := AurSetClientes.Current<TClientes>;

         TClientes(Cliente).DATANASCIMENTO := edtDataNascimento.Date;
         TClientes(Cliente).NOME := edtNomeCliente.Text;
         TClientes(Cliente).TELEFONE := edtTelefone.Text;
         TClientes(Cliente).DOCUMENTO := edtDocumento.Text;

         if Modo = 'Inserir' then
            Client.Post(Cliente)
         else
            Client.Put(Cliente);

         ManipularDadosEndereco(TClientes(Cliente));
      except
         on E: Exception do
            raise;
      end;
   finally
      if (Modo = 'Inserir') and Assigned(Cliente) then
         FreeAndNil(Cliente);
   end;
end;

procedure TFormMain.ManipularDadosPedidos;
var
   Pedido: TPedido;
begin
   try
      Pedido := nil;
      try
         if Modo = 'Inserir' then
            Pedido := TPedido.Create
         else
            Pedido := AurSetPedido.Current<TPedido>;

         Pedido.Cliente := Client.Get<TClientes>(StrToInt(EdtFtPCliente.Text));
         if Pedido.Cliente.Id.ToString = edtFtPVendedor.Text then
            Pedido.Vendedor := Pedido.Cliente
         else
            Pedido.Vendedor := Client.Get<TClientes>
               (StrToInt(edtFtPVendedor.Text));

         Pedido.DATAVENDA := DateFtPDataVenda.Date;

         if Modo = 'Inserir' then
            Client.Post(Pedido)
         else
            Client.Put(Pedido);
      except
         on E: Exception do
            raise
      end;
   finally
      if (Modo = 'Inserir') and Assigned(Pedido) then
      begin
         lblPedidoItens.Caption := Pedido.Id.ToString;
         FreeAndNil(Pedido);
      end;
   end;
end;

procedure TFormMain.ManipularDadosEndereco(Cliente: TClientes);
var
   Endereco: TEndereco;
   Enderecos: TList<TEndereco>;
begin
   Endereco := nil;
   Enderecos := nil;
   Cliente := nil;
   try
      try
         if Modo = 'Inserir' then
            Endereco := TEndereco.Create
         else
         begin
            Enderecos := Client.List<TEndereco>
               (Format('$filter=(CLIENTES eq %s)', [Cliente.Id.ToString]));

            if (Assigned(Enderecos) and (Enderecos.Count > 0)) then
               Endereco := Enderecos[0]
            else
               Endereco := TEndereco.Create;
         end;

         Endereco.Clientes := Cliente;
         Endereco.CIDADE := edtCidadeCliente.Text;
         Endereco.LOGRADOURO := edtLogradouroCliente.Text;
         Endereco.BAIRRO := edtBairroCliente.Text;
         Endereco.UF := cmbEstado.ItemIndex;
         Endereco.CEP := edtCEPCliente.Text;
         Endereco.REFERENCIA := edtReferenciaCliente.Text;
         Endereco.NUMERO := StrToIntDef(edtNumeroCliente.Text, 0);

         if Modo = 'Inserir' then
            Client.Post(Endereco)
         else
            Client.Put(Endereco);
      except
         on E: Exception do
            raise
      end;
   finally
      if (Modo = 'Inserir') and Assigned(Endereco) then
         FreeAndNil(Endereco);
      if Assigned(Enderecos) then
         Enderecos.Free;
   end;
end;

procedure TFormMain.ManipularDadosFabricante;
var
   Fabricante: TFabricantes;
begin
   try
      try
         if Modo = 'Inserir' then
            Fabricante := TFabricantes.Create
         else
            Fabricante := AurSetFabricantes.Current<TFabricantes>;

         Fabricante.NOME := edtNomeFabricante.Text;

         if Modo = 'Inserir' then
            Client.Post(Fabricante)
         else
            Client.Put(Fabricante);
      except
         on E: Exception do
            raise
      end;
   finally
      if (Modo = 'Inserir') and Assigned(Fabricante) then
         FreeAndNil(Fabricante);
   end;
end;

procedure TFormMain.ManipularDadosItens;
var
   Item: TItens;
   Produto: TProduto;
   Pedido: TPedido;
begin
   Pedido := nil;
   Produto := nil;
   Item := nil;
   try
      try
         if Modo = 'Inserir' then
            Item := TItens.Create
         else
            Item := AurSetItens.Current<TItens>;

         Item.QTDE := StrToInt(edtQtdDtP.Text);
         Item.VALORVENDA := cxCurrValorVendaDtP.Value;

         Item.CODPRODUTO := Client.Get<TProduto>(StrToInt(edtProdutoDtP.Text));

         Item.CodPedido := Client.Get<TPedido>
            (StrToInt(lblPedidoItens.Caption));

         Item.VRTOTAL := FloatToCurr(StrToFloat(edtQtdDtP.Text) *
            cxCurrValorVendaDtP.Value);

         if Modo = 'Inserir' then
            Client.Post(Item)
         else
            Client.Put(Item);
      except
         on E: Exception do
            raise
      end;
   finally
      if (Modo = 'Inserir') then
      begin
         if Assigned(Item) then
            FreeAndNil(Item);
         if Assigned(Pedido) then
            Pedido.Free;
         if Assigned(Produto) then
            Produto.Free;
      end;

   end;
end;

procedure TFormMain.ManipularDadosProduto;
var
   Produto: TProduto;
begin
   try
      try
         if Modo = 'Inserir' then
            Produto := TProduto.Create
         else
            Produto := AurSetProdutos.Current<TProduto>;

         Produto.Fabricante := Client.Get<TFabricantes>
            (StrToInt(edtFabricante.Text));
         Produto.NOME := edtNomeProduto.Text;
         Produto.ALTURA := StrToFloat(edtAltura.Text);
         Produto.LARGURA := StrToFloat(edtLargura.Text);
         Produto.COMPRIMENTO := StrToFloat(edtComprimento.Text);
         Produto.PRECOCOMPRA := edtPrecoCompra.Value;
         Produto.PRECOVENDA := edtPrecoVenda.Value;

         if Modo = 'Inserir' then
            Client.Post(Produto)
         else
            Client.Put(Produto);
      except
         on E: Exception do
            raise;
      end;
   finally
      if Assigned(Produto) and (Modo = 'Inserir') then
         FreeAndNil(Produto);

   end;
end;

procedure TFormMain.PagePedidoChange(Sender: TObject);
var
   Clientes: TList<TClientes>;
   Cliente: TClientes;
   Vendedor: TClientes;
   Vendedores: TList<TClientes>;
begin
   Clientes := nil;
   Vendedores := nil;
   try
      if PagePedido.ActivePage = TabDetalhePedido then
      begin
         PuxarCamposPedidos;
         CarregarDadosItens;
         PagePedido.ActivePage := TabDetalhePedido;
         Clientes := Client.List<TClientes>(Format('$filter=ID eq %s',
            [EdtFtPCliente.Text]));
         Cliente := Clientes[0];
         lblClienteDtP.Caption := Cliente.NOME;

         Vendedores := Client.List<TClientes>(Format('$filter=ID eq %s',
            [edtFtPVendedor.Text]));
         Vendedor := Vendedores[0];
         lblVendedorPedido.Caption := Vendedor.NOME;

         pnlPedido.Enabled := False;
         pnlBotoesDtP.Enabled := True;
         pnlDetalhePedido.Visible := False;
      end;
   finally
      if Assigned(Clientes) then
         Clientes.Free;
      if Assigned(Clientes) then
         Vendedores.Free;
   end;
end;

procedure TFormMain.btnPedidoClick(Sender: TObject);
begin

   MoverTab(TabPedido);
   PagePedido.ActivePageIndex := 0;
end;

procedure TFormMain.btnSalvarListagemClick(Sender: TObject);
var
   Tipo: String;
   Produto: TProduto;
begin
   Tipo := lblListagem.Caption;

   if Trim(cmbListagem.Text) = '' then
      raise Exception.Create('Necessário selecionar um item!');

   if (lblListagem.Caption = 'PRODUTOS') then
   begin
      edtProdutoDtP.Text :=
         IntToStr(NativeInt(cmbListagem.Items.Objects[cmbListagem.ItemIndex]));
      lblCodProduto.Caption := cmbListagem.Text;

      Produto := Client.Get<TProduto>(StrToInt(edtProdutoDtP.Text));
      cxCurrValorVendaDtP.Value := Produto.PRECOVENDA;
   end
   else if Tipo = 'CLIENTES' then
   begin
      EdtFtPCliente.Text :=
         IntToStr(NativeInt(cmbListagem.Items.Objects[cmbListagem.ItemIndex]));
      lblClienteDtP.Caption := cmbListagem.Text;
      EdtFtPCliente.Color := clWhite;
      lblClienteDtP.Font.Color := clBlack;
   end
   else if Tipo = 'FABRICANTES' then
   begin
      edtFabricante.Text :=
         IntToStr(NativeInt(cmbListagem.Items.Objects[cmbListagem.ItemIndex]));
      lblFabricante.Caption := cmbListagem.Text;
      edtFabricante.Color := clWhite;
      lblFabricante.Font.Color := clBlack;
   end
   else
   begin
      edtFtPVendedor.Text :=
         IntToStr(NativeInt(cmbListagem.Items.Objects[cmbListagem.ItemIndex]));
      lblVendedorPedido.Caption := cmbListagem.Text;
      edtFtPVendedor.Color := clWhite;
      lblVendedorPedido.Font.Color := clBlack;
   end;
   FecharListagem;
end;

procedure TFormMain.Button1Click(Sender: TObject);
begin
   FecharListagem;
end;

procedure TFormMain.btnInserirItensClick(Sender: TObject);
begin
   Modo := 'Inserir';
   LimparCamposItens;
   pnlDetalhePedido.Visible := True;
   pnlBotoesDtP.Enabled := False;
   pnlBotoesMenu.Enabled := False;
end;

procedure TFormMain.SpeedButton15Click(Sender: TObject);
var
   Produtos: TList<TProduto>;
   i: Integer;
begin
   try
      MostrarListagem;
      lblListagem.Caption := 'PRODUTOS';
      Produtos := nil;
      Produtos := Client.List<TProduto>;

      cmbListagem.Items.Clear;
      for i := 0 to Produtos.Count - 1 do
         cmbListagem.Items.AddObject(Produtos[i].NOME, TObject(Produtos[i].Id));
      cmbListagem.Text := '';

   finally
      if Assigned(Produtos) then
         FreeAndNil(Produtos);
   end;
end;

procedure TFormMain.btnSalvarPedidoClick(Sender: TObject);
begin
   try
      ValidarPedidos;
      ManipularDadosPedidos;
      pnlPedido.Enabled := False;
      ShowMessage('Salvo com Sucesso!');
      pnlBotoesDtP.Enabled := True;
   except
      on E: Exception do
         ShowMessage(E.Message);
   end;
end;

procedure TFormMain.btnInserirPedidoClick(Sender: TObject);
begin
   Modo := 'Inserir';
   PagePedido.ActivePageIndex := 1;
   pnlPedido.Enabled := True;
   pnlBotoesDtP.Enabled := False;
   pnlDetalhePedido.Visible := False;

   LimparCamposPedidos;
   DateFtPDataVenda.Date := Date;
end;

procedure TFormMain.btnPesquisarClick(Sender: TObject);
begin
   GerarDataPedido := False;
   CarregarDadosPedidos;
end;

procedure TFormMain.ClonarItem(CodPedido: Integer; CodPedidoNovo: TPedido);
var
   Item, ItemNovo: TItens;
begin
   ItemNovo := nil;
   try
      Item := Client.Get<TItens>(CodPedido);
      ItemNovo := TItens.Create;
      ItemNovo.CodPedido := CodPedidoNovo;
      ItemNovo.QTDE := Item.QTDE;
      ItemNovo.VALORVENDA := Item.VALORVENDA;
      ItemNovo.CODPRODUTO := Item.CODPRODUTO;
      ItemNovo.VRTOTAL := Item.VRTOTAL;
      Client.Post(ItemNovo);
   finally
      if Assigned(ItemNovo) then
         ItemNovo.Free;
   end;
end;

procedure TFormMain.cxCurrValorVendaDtPExit(Sender: TObject);
begin
   CalcularVrTotalItens
end;

procedure TFormMain.cxCurrValorVendaDtPKeyUp(Sender: TObject; var Key: Word;
   Shift: TShiftState);
begin
   CalcularVrTotalItens
end;

procedure TFormMain.cxGridItensCellDblClick(Sender: TcxCustomGridTableView;
   ACellViewInfo: TcxGridTableDataCellViewInfo; AButton: TMouseButton;
   AShift: TShiftState; var AHandled: Boolean);
begin
   EditarItens;
end;

procedure TFormMain.cxGridPedidoCellDblClick(Sender: TcxCustomGridTableView;
   ACellViewInfo: TcxGridTableDataCellViewInfo; AButton: TMouseButton;
   AShift: TShiftState; var AHandled: Boolean);
begin
   try
      PuxarCamposPedidos;
      CarregarDadosItens;
      PagePedido.ActivePage := TabDetalhePedido;

      pnlPedido.Enabled := False;
      pnlBotoesDtP.Enabled := True;
      pnlDetalhePedido.Visible := False;
   except
      on E: Exception do
         ShowMessage(E.Message);
   end;
end;

procedure TFormMain.EdtFtPClienteExit(Sender: TObject);
var
   Cliente: TClientes;
begin
   try
      Cliente := Client.Get<TClientes>(StrToInt(EdtFtPCliente.Text));
      if not Assigned(Cliente) then
      begin
         EdtFtPCliente.Color := clRed;
         with lblClienteDtP do
         begin
            Font.Color := clRed;
            Caption := 'Cliente não cadastrado!';
         end;
      end
      else
      begin
         EdtFtPCliente.Color := clWhite;
         with lblClienteDtP do
         begin
            Font.Color := clBlack;
            Caption := Cliente.NOME;
         end;
      end;
   except
      on E: Exception do
         raise;
   end;
end;

procedure TFormMain.edtFtPVendedorExit(Sender: TObject);
var
   Vendedor: TClientes;
begin
   try
      Vendedor := Client.Get<TClientes>(StrToInt(EdtFtPCliente.Text));
      if not Assigned(Vendedor) then
      begin
         edtFtPVendedor.Color := clRed;
         with lblVendedorPedido do
         begin
            Font.Color := clRed;
            Caption := 'Vendedor não cadastrado!';
         end;
      end
      else
      begin
         edtFtPVendedor.Color := clWhite;
         with lblVendedorPedido do
         begin
            Font.Color := clBlack;
            Caption := Vendedor.NOME;
         end;
      end;
   except
      on E: Exception do
         raise;
   end;
end;

procedure TFormMain.edtProdutoDtPExit(Sender: TObject);
var
   Produto: TProduto;
begin
   try
      Produto := Client.Get<TProduto>(StrToInt(edtProdutoDtP.Text));
      if not Assigned(Produto) then
      begin
         edtProdutoDtP.Color := clRed;
         with lblCodProduto do
         begin
            Font.Color := clRed;
            Caption := 'Pedido NÃO CADASTRADO!';
         end;
      end
      else
      begin
         edtProdutoDtP.Color := clWhite;
         with lblCodProduto do
         begin
            Font.Color := clBlack;
            Caption := Produto.NOME;
         end;
      end;
   except
      on E: Exception do
         raise;
   end;
end;

procedure TFormMain.edtQtdDtPKeyUp(Sender: TObject; var Key: Word;
   Shift: TShiftState);
begin
   CalcularVrTotalItens;
end;

procedure TFormMain.PagePedidoChanging(Sender: TObject;
   var AllowChange: Boolean);
begin
   if pnlDetalhePedido.Visible then
      AllowChange := False
   else
      AllowChange := True;
end;

procedure TFormMain.SpeedButton12Click(Sender: TObject);
begin
   if AurSetItens.IsEmpty then
   begin
      ShowMessage('Selecione um item para fazer a edição!');
      abort;
   end;

   EditarItens;
   CalcularVrTotalDoPedido;
end;

procedure TFormMain.SpeedButton16Click(Sender: TObject);
begin
   validarItens;
   ManipularDadosItens;
   CarregarDadosItens;

   pnlDetalhePedido.Visible := False;
   pnlBotoesDtP.Enabled := True;
   pnlBotoesMenu.Enabled := True;
   ShowMessage('Salvo com Sucesso!');
end;

procedure TFormMain.SpeedButton1Click(Sender: TObject);
var
   Clientes: TList<TClientes>;
   i: Integer;
begin
   Clientes := nil;
   try
      MostrarListagem;
      lblListagem.Caption := 'CLIENTES';

      Clientes := Client.List<TClientes>;

      cmbListagem.Items.Clear;
      for i := 0 to Clientes.Count - 1 do
         cmbListagem.Items.AddObject(Clientes[i].NOME, TObject(Clientes[i].Id));
      cmbListagem.Text := '';
   finally
      if Assigned(Clientes) then
         FreeAndNil(Clientes);
   end;
end;

procedure TFormMain.SpeedButton2Click(Sender: TObject);
var
   Clientes: TList<TClientes>;
   i: Integer;
begin
   Clientes := nil;
   try
      MostrarListagem;
      lblListagem.Caption := 'VENDEDOR';
      Clientes := Client.List<TClientes>;
      cmbListagem.Items.Clear;
      for i := 0 to Clientes.Count - 1 do
         cmbListagem.Items.AddObject(Clientes[i].NOME, TObject(Clientes[i].Id));
      cmbListagem.Text := '';
   finally
      if Assigned(Clientes) then
         FreeAndNil(Clientes);
   end;
end;

procedure TFormMain.SpeedButton3Click(Sender: TObject);
var
   Fabricante: TList<TClientes>;
   i: Integer;
begin
   Fabricante := nil;
   try
      lblListagem.Caption := 'FABRICANTES';
      MostrarListagem;

      Fabricante := Client.List<TClientes>;

      cmbListagem.Items.Clear;
      for i := 0 to Fabricante.Count - 1 do
         cmbListagem.Items.AddObject(Fabricante[i].NOME,
            TObject(Fabricante[i].Id));
      cmbListagem.Text := '';

   finally
      if Assigned(Fabricante) then
         FreeAndNil(Fabricante);
   end;
end;

end.
