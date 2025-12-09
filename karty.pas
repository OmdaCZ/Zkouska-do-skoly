unit karty;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Vcl.StdCtrls;

type
  TForm1 = class(TForm)
    Button1: TButton;
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  Form1: TForm1;

implementation

{$R *.dfm}

function cdtDraw(FC:HDC; X,Y,Card,Typ:Integer; Color:TColor):Integer; StdCall; external 'CARDS.DLL';
function cdtInit(var Width,Height:Integer):Integer; StdCall; external 'CARDS.DLL';
function cdtTerm:Integer; StdCall; external 'CARDS.DLL';

procedure TForm1Button1Click(Sender: TObject);
var i,j,vyska,sirka,karta: integer;
begin
  cdtInit(vyska,sirka);
      karta:=2;
      cdtDraw(Form1.Canvas.Handle,100,100,karta,0,clWhite);
      sleep(6);
  end;
end.
