unit UInterstitialHelper;

interface
uses
  UInterstitialHelperCallback,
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
  [JavaSignature('com/drh/customad/InterstitialHelper')]
  JInterstitialHelper = interface(JObject)
  ['{B1C2D3E4-F5A6-4712-BCDE-234567890ABC}']

  // Métodos de instancia
  procedure loadAd(activity: JActivity; adUnitId: JString); cdecl;
  procedure showAd(activity: JActivity); cdecl;
  function isAdAvailable: Boolean; cdecl;
end;

type
  JInterstitialHelperClass = interface(JObjectClass)
  ['{A1B2C3D4-E5F6-4712-ABCD-1234567890AB}']
  {constructor Init es heredado de JObjectClass}
  function init(callback: JInterstitialHelperCallback): JInterstitialHelper; cdecl;
end;

type
  TJInterstitialHelper = class(TJavaGenericImport<JInterstitialHelperClass, JInterstitialHelper>)
end;

implementation

end.
