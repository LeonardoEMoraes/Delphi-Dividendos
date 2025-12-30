unit uFrmMain;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Vcl.StdCtrls, IdBaseComponent,
  IdComponent, IdTCPConnection, IdTCPClient, IdHTTP, IdAuthentication,
  IdIOHandler, IdIOHandlerSocket, IdIOHandlerStack, IdSSL, IdSSLOpenSSL, URLmon,
  Data.DB, Datasnap.DBClient, Vcl.Grids, Vcl.DBGrids, Vcl.Mask, Vcl.DBCtrls;

type
  TForm1 = class(TForm)
    Memo1: TMemo;
    ClientDataSet1: TClientDataSet;
    ClientDataSet1datacom: TDateTimeField;
    ClientDataSet1datapagamento: TDateTimeField;
    ClientDataSet1dividendos: TFloatField;
    DataSource1: TDataSource;
    DBGrid1: TDBGrid;
    Button1: TButton;
    Label1: TLabel;
    edCodigoAcao: TEdit;
    procedure FormShow(Sender: TObject);
    Function Dividendos(vpCodigoAcao: String): Boolean;
    procedure Button1Click(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  Form1: TForm1;

implementation

{$R *.dfm}

procedure TForm1.Button1Click(Sender: TObject);
begin
  Dividendos(Trim(edCodigoAcao.Text));
end;

function TForm1.Dividendos(vpCodigoAcao: String): Boolean;
  function ExtractText(aText, OpenTag, CloseTag : String) : String;
  var
    iAux, kAux : Integer;
  begin
    Result := '';

    if (Pos(CloseTag, aText) <> 0) and (Pos(OpenTag, aText) <> 0) then
    begin
      iAux := Pos(OpenTag, aText) + Length(OpenTag);
      kAux := Pos(CloseTag, aText);
      Result := Copy(aText, iAux, kAux-iAux);
    end;
  end;

  function ApenasDividendos(vpsCampo: String) : Boolean;
  begin
    result := False;
    if (Pos('Lote', vpsCampo) = 0) and (Pos('Mercado', vpsCampo) = 0) and
    (Pos('Compra', vpsCampo) = 0) and (Pos('Venda', vpsCampo) = 0) and
    (Pos('Outros', vpsCampo) = 0) then
      Result := True;
  end;
var
  destino : String;
  I, data: Integer;
  f: TDateTime;
begin
  destino := 'C:\.txt';
  URLDownloadToFile(nil,pchar('https://statusinvest.com.br/acoes/'+Trim(vpCodigoAcao)),pchar(destino),0,nil);
  Memo1.Lines.LoadFromFile(destino);

  if not ClientDataSet1.Active then
    ClientDataSet1.CreateDataSet;

  ClientDataSet1.EmptyDataSet;
  data := 0;
  for I := 0 to Memo1.Lines.Count - 1 do begin
    if Pos('<td>', Memo1.Lines[I]) > 0 then begin
      if TryStrToDate(ExtractText(Memo1.Lines[I], '<td>', '</td>'), f) then begin
        data := data + 1;

        if (data <> 2) and (Pos('Lote', Memo1.Lines[I]) = 0) then
          ClientDataSet1.Append;

        if data = 1 then
          ClientDataSet1datacom.AsDateTime := StrToDateTime(ExtractText(Memo1.Lines[I], '<td>', '</td>'))
        else
          ClientDataSet1datapagamento.AsDateTime := StrToDateTime(ExtractText(Memo1.Lines[I], '<td>', '</td>'));
      end else begin
        data := 0;
        if ApenasDividendos(Memo1.Lines[I]) then begin
          ClientDataSet1dividendos.AsFloat := StrToFloat(ExtractText(Memo1.Lines[I], '<td>', '</td>'));
          ClientDataSet1.Post;
        end;
      end;
    end;
  end;
  ClientDataSet1.Close;
  ClientDataSet1.Open;
end;

procedure TForm1.FormShow(Sender: TObject);
begin
  edCodigoAcao.Text := '';
end;

end.
