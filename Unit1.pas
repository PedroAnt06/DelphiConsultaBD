unit Unit1;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Vcl.StdCtrls, Vcl.ExtCtrls, Data.DB,
  Vcl.Grids, Vcl.DBGrids;

type
  TForm1 = class(TForm)
    opcoes: TRadioGroup;
    lblConsulta: TLabel;
    txtConsulta: TEdit;
    btConsulta: TButton;
    DBGrid1: TDBGrid;
    procedure opcoesClick(Sender: TObject);
    procedure btConsultaClick(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  Form1: TForm1;

implementation

{$R *.dfm}

uses DMUnit2;

procedure TForm1.btConsultaClick(Sender: TObject);
begin
  DataModule2.Query.Close;
  DataModule2.Query.SQL.Clear;

  if (opcoes.ItemIndex = 0) then
    begin
      DataModule2.Query.SQL.ADD('SELECT * FROM cliente WHERE nome LIKE :pConsulta');
      DataModule2.Query.ParamByName('pConsulta').AsString := txtConsulta.Text + '%';
    end;

  if (opcoes.ItemIndex = 1) then
    begin
      DataModule2.Query.SQL.ADD('SELECT * FROM cliente WHERE bairro LIKE :pConsulta');
      DataModule2.Query.ParamByName('pConsulta').AsString := txtConsulta.Text + '%';
    end;

  DataModule2.Query.Open;
end;

procedure TForm1.opcoesClick(Sender: TObject);
begin
  if (opcoes.ItemIndex = 1) then
    begin
       lblConsulta.Caption := 'Digite o Bairro';
    end;
  if (opcoes.ItemIndex = 0) then
    begin
       lblConsulta.Caption := 'Digite o Nome';
    end;

end;

end.
