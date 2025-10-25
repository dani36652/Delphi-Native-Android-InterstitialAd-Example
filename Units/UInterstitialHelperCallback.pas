unit UInterstitialHelperCallback;

interface
uses
  System.Classes, System.Types, System.SysConst, System.SysUtils,
  Androidapi.JNI.AdMob,
  Androidapi.JNI.Webkit, FMX.VirtualKeyboard,
  Androidapi.JNI.Print, Androidapi.JNI.Util,
  fmx.Platform.Android, System.Messaging,
  Androidapi.jni,fmx.helpers.android, Androidapi.Jni.app,
  Androidapi.Jni.GraphicsContentViewText, Androidapi.JniBridge,
  Androidapi.JNI.Os, Androidapi.Jni.Telephony,
  Androidapi.JNI.JavaTypes,Androidapi.Helpers,
  Androidapi.JNI.Widget,System.Permissions,
  FMX.DialogService,Androidapi.Jni.Provider,Androidapi.Jni.Net,
  fmx.TextLayout,AndroidAPI.JNI.Support;

type
  [JavaSignature('com/drh/customad/InterstitialHelperCallback')]
  JInterstitialHelperCallback = interface(IJavaInstance)
  ['{12345678-ABCD-1234-ABCD-9876543210AB}']
  procedure onAdLoaded; cdecl;
  procedure onAdFailed(errorMessage: JString); cdecl;
  procedure onAdClosed; cdecl;
end;

type
  TOnAdLoadedEvent = procedure of object;
  TOnAdFailedEvent = procedure(const ErrorMessage: string) of object;
  TOnAdClosedEvent = procedure of object;

type
  TInterstitialHelperCallback = class(TJavaLocal, JInterstitialHelperCallback)
private
  FOnAdLoaded: TOnAdLoadedEvent;
  FOnAdFailed: TOnAdFailedEvent;
  FOnAdClosed: TOnAdClosedEvent;
public
  constructor Create(
  AOnAdLoaded: TOnAdLoadedEvent;
  AOnAdFailed: TOnAdFailedEvent;
  AOnAdClosed: TOnAdClosedEvent);

  procedure onAdLoaded; cdecl;
  procedure onAdFailed(errorMessage: JString); cdecl;
  procedure onAdClosed; cdecl;

  property OnLoaded: TOnAdLoadedEvent read FOnAdLoaded write FOnAdLoaded;
  property OnFailed: TOnAdFailedEvent read FOnAdFailed write FOnAdFailed;
  property OnClosed: TOnAdClosedEvent read FOnAdClosed write FOnAdClosed;
end;

implementation

{ TInterstitialHelperCallback }

constructor TInterstitialHelperCallback.Create(AOnAdLoaded: TOnAdLoadedEvent;
  AOnAdFailed: TOnAdFailedEvent; AOnAdClosed: TOnAdClosedEvent);
begin
  inherited Create;
  FOnAdLoaded:= AOnAdLoaded;
  FOnAdFailed:= AOnAdFailed;
  FOnAdClosed:= AOnAdClosed;
end;

procedure TInterstitialHelperCallback.onAdClosed;
begin
  if Assigned(FOnAdClosed) then
    FOnAdClosed;
end;

procedure TInterstitialHelperCallback.onAdFailed(errorMessage: JString);
begin
  if Assigned(FOnAdFailed) then
    FOnAdFailed(JStringToString(errorMessage));
end;

procedure TInterstitialHelperCallback.onAdLoaded;
begin
  if Assigned(FOnAdLoaded) then
    FOnAdLoaded;
end;

end.

