program InterstitialAd;

uses
  System.StartUpCopy,
  FMX.Forms,
  UMain in 'UMain.pas' {Form1},
  UInterstitialAd in 'Units\UInterstitialAd.pas',
  UInterstitialHelper in 'Units\UInterstitialHelper.pas',
  UInterstitialHelperCallback in 'Units\UInterstitialHelperCallback.pas';

{$R *.res}

begin
  Application.Initialize;
  Application.CreateForm(TForm1, Form1);
  Application.Run;
end.
