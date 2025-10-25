(*
  Author: Daniel Rodriguez Hernandez
  Date: 24/10/2025

  Note:
    ---For Running this example you need to set AdmobService to "True" in
    your project settings.---

    Delphi was my first programming language when I was 17. Ever since that
    very first “Hello World” in Borland Delphi 7, my nights were never
    the same — that’s when this beautiful, never-ending adventure began,
    one that keeps surprising me with something new every time.

    Later on, I discovered that Delphi could be used to build mobile apps,
    and honestly, my heart exploded with more excitement and love than any woman
    had ever made me feel haha :P.
    I want to wrap up this note by thanking Delphi and the entire developer
    community for always being there when I’ve had questions, for making
    software development my safe haven during tough times, and because
    Delphi — along with the hard work of studying it — has literally
    put food on the table.

    Big thanks to Embarcadero Tech for keeping such a wonderful language
    alive and on the cutting edge. I hope this and other examples
    I’ve shared (and will continue to share) are helpful to you all.
*)
unit UMain;

interface

uses
  UInterstitialAd,
  System.SysUtils, System.Types, System.UITypes, System.Classes, System.Variants,
  FMX.Types, FMX.Controls, FMX.Forms, FMX.Graphics, FMX.Dialogs,
  FMX.Controls.Presentation, FMX.StdCtrls;

type
  TForm1 = class(TForm)
    Label1: TLabel;
    procedure FormCreate(Sender: TObject);
    procedure FormShow(Sender: TObject);
  private
    { Private declarations }
    procedure OnAdLoaded;
    procedure OnAdFailed(const ErrorMessage: string);
    procedure OnAdClosed;
  public
    { Public declarations }
    FInterstitialAd: TInterstitialAd;
  end;

var
  Form1: TForm1;

implementation

{$R *.fmx}

procedure TForm1.FormCreate(Sender: TObject);
begin
  FInterstitialAd:= TInterstitialAd.Create(Self);
  FInterstitialAd.OnAdLoaded:= OnAdLoaded;
  FInterstitialAd.OnAdFailed:= OnAdFailed;
  FInterstitialAd.OnAdClosed:= OnAdClosed;
  FInterstitialAd.TestMode:= True;
end;

procedure TForm1.FormShow(Sender: TObject);
begin
  FInterstitialAd.Show;
end;

procedure TForm1.OnAdClosed;
begin
  Label1.Text:= 'Interstitial Ad Closed';
end;

procedure TForm1.OnAdFailed(const ErrorMessage: string);
begin
  Label1.Text:= 'Interstitial Ad Load Failed: ' + ErrorMessage;
end;

procedure TForm1.OnAdLoaded;
begin
  Label1.Text:= 'Interstitial Ad Loaded';
end;

end.
