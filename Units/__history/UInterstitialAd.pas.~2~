unit UInterstitialAd;

interface
uses
  FMX.Forms,
  UInterstitialHelperCallback, UInterstitialHelper,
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
  TOnAdLoadedEvent = procedure of object;
  TOnAdFailedEvent = procedure(const ErrorMessage: string) of object;
  TOnAdClosedEvent = procedure of object;

type TInterstitialAd = class(TComponent)
  private
    FCallback: TInterstitialHelperCallback;
    FAd: JInterstitialHelper;
    FAdUnitID: string;
    FCustomOnAdLoaded: TOnAdLoadedEvent;
    FOnAdLoaded: TOnAdLoadedEvent;
    FOnAdFailed: TOnAdFailedEvent;
    FOnAdClosed: TOnAdClosedEvent;
    FTestMode: Boolean;
    procedure setAdUnitID(const AValue: string);
    procedure setOnAdLoaded(const AValue: TOnAdLoadedEvent);
    procedure setOnAdFailed(const AValue: TOnAdFailedEvent);
    procedure setOnAdClosed(const AValue: TOnAdClosedEvent);
    procedure OnLoaded;
  public
    constructor Create(AOwner: TComponent); override;
    destructor Destroy; override;
    property OnAdLoaded: TOnAdLoadedEvent read FOnAdLoaded write setOnAdLoaded;
    property OnAdFailed: TOnAdFailedEvent read FOnAdFailed write setOnAdFailed;
    property OnAdClosed: TOnAdClosedEvent read FOnAdClosed write setOnAdClosed;
    property AdUnitID: string read FAdUnitID write setAdUnitID;
    property TestMode: Boolean read FTestMode write FTestMode default False;
    procedure Show;
end;

implementation

{ TInterstitialAd }

constructor TInterstitialAd.Create(AOwner: TComponent);
begin
  inherited;
  FOnAdLoaded:= OnLoaded;
  FOnAdFailed:= nil;
  FOnAdClosed:= nil;
  FAdUnitID:= string.Empty;
  FTestMode:= False;
  FCallback:= TInterstitialHelperCallback.Create(FOnAdLoaded, FOnAdFailed, FOnAdClosed);
  FAd:= TJInterstitialHelper.JavaClass.init(FCallback);
end;

destructor TInterstitialAd.Destroy;
begin
  FOnAdLoaded:= nil;
  FOnAdFailed:= nil;
  FOnAdClosed:= nil;
  FAdUnitID:= string.Empty;
  if Assigned(FCallback) then
    FreeAndNil(FCallback);
  FAd:= nil;
  inherited;
end;

procedure TInterstitialAd.OnLoaded;
begin
  FAd.showAd(TAndroidHelper.Activity);
  if Assigned(FCustomOnAdLoaded) then
    FCustomOnAdLoaded;
end;

procedure TInterstitialAd.setAdUnitID(const AValue: string);
begin
  if AValue <> FAdUnitID then
    FAdUnitID:= AValue;
end;

procedure TInterstitialAd.setOnAdClosed(const AValue: TOnAdClosedEvent);
begin
  FOnAdClosed:= AValue;
  FCallback.OnClosed:= FOnAdClosed;
end;

procedure TInterstitialAd.setOnAdFailed(const AValue: TOnAdFailedEvent);
begin
  FOnAdFailed:= AValue;
  FCallback.OnFailed:= FOnAdFailed;
end;

procedure TInterstitialAd.setOnAdLoaded(const AValue: TOnAdLoadedEvent);
begin
  FCustomOnAdLoaded := AValue;
end;

procedure TInterstitialAd.Show;
begin
  (*
    "ca-app-pub-3940256099942544/1033173712"
    is Google's Testing AdUnit ID
  *)
  if not FTestMode then
    FAd.loadAd(TAndroidHelper.Activity, StringToJString(FAdUnitID))
  else
    FAd.loadAd(TAndroidHelper.Activity,
    StringToJString('ca-app-pub-3940256099942544/1033173712'));
end;

end.
