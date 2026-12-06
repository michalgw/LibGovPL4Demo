unit Unit1;

{$mode objfpc}{$H+}
{$codepage utf8}

interface

uses
  Classes, SysUtils, Forms, Controls, Graphics, Dialogs, ComCtrls, StdCtrls,
  ExtCtrls, EditBtn, Spin, DateTimePicker, Grids, LibGovPl4Intf, LibGovPl4Obj,
  LibGovPl4Backend, LibGovPl4XAdES, LibGovPl4EDek, LibGovPl4JPK, LibGovPl4XML,
  LibGovPl4Vies;

type

  { TForm1 }

  TForm1 = class(TForm)
    ButtonCertLoadFromFile: TButton;
    ButtonObjCount: TButton;
    ButtonObjShow: TButton;
    ButtonObjClear: TButton;
    ButtonKSeFInvGet: TButton;
    ButtonKSeFInvHide: TButton;
    ButtonKSeFInvSend: TButton;
    ButtonKSeFInvShow: TButton;
    ButtonKSeFInvStat: TButton;
    ButtonCertReload: TButton;
    ButtonJPKBUPO: TButton;
    ButtonJPKBWyslij: TButton;
    ButtonEDBUPO: TButton;
    ButtonEDBWyslij: TButton;
    ButtonEdekPodpiszCert: TButton;
    ButtonCertWybierz: TButton;
    ButtonEdekPodpiszAut: TButton;
    ButtonJPKPodpiszCert: TButton;
    ButtonJPKPodpiszAut: TButton;
    ButtonPKCS11Info: TButton;
    ButtonPKCS11SesClose: TButton;
    ButtonPKCS11SesInfo: TButton;
    ButtonPKCS11SesLogin: TButton;
    ButtonPKCS11SesLogout: TButton;
    ButtonPKCS11SesStart: TButton;
    ButtonPKCS11Slots: TButton;
    ButtonShowCert: TButton;
    ButtonSetup: TButton;
    ButtonViesCheckStatus: TButton;
    ButtonViesVatCheck: TButton;
    ButtonViesVatTestService: TButton;
    ButtonXMLTrans: TButton;
    ButtonXMLTransAdd: TButton;
    ButtonXMLVer: TButton;
    ButtonXMLVerAdd: TButton;
    CheckBoxJPKBCert: TCheckBox;
    CheckBoxJPKPCAdHoc: TCheckBox;
    CheckBoxEDekC14N: TCheckBox;
    CheckBoxJPKPAAdHoc: TCheckBox;
    CheckBoxLibXML2Cache: TCheckBox;
    CheckBoxXAdESCzas: TCheckBox;
    CheckBoxXMLTransOpen: TCheckBox;
    ComboBoxEDBRodzBram: TComboBox;
    ComboBoxJPKBRodzBramUPO: TComboBox;
    ComboBoxJPKPCRodzBram: TComboBox;
    ComboBoxEDBRodzBramUPO: TComboBox;
    ComboBoxEDBRodzPodp: TComboBox;
    ComboBoxJPKCert: TComboBox;
    ComboBoxJPKPARodzBram: TComboBox;
    ComboBoxJPKBRodzBram: TComboBox;
    ComboBoxPKCS11Cert: TComboBox;
    ComboBoxPKCS11UserType: TComboBox;
    ComboBoxViesCountry: TComboBox;
    ComboBoxViesReqCountry: TComboBox;
    ComboBoxXAdESSHA: TComboBox;
    ComboBoxEdekCert: TComboBox;
    ComboBoxAES256: TComboBox;
    ComboBoxBase64: TComboBox;
    ComboBoxEDek: TComboBox;
    ComboBoxHTTPCli: TComboBox;
    ComboBoxMD5: TComboBox;
    ComboBoxRandGen: TComboBox;
    ComboBoxRSAEnc: TComboBox;
    ComboBoxSHA1: TComboBox;
    ComboBoxSHA256: TComboBox;
    ComboBoxSign: TComboBox;
    ComboBoxXMLC14N: TComboBox;
    ComboBoxXMLRead: TComboBox;
    ComboBoxZip: TComboBox;
    DateTimePickerEDPDataU: TDateTimePicker;
    DateTimePickerJPKPDataU: TDateTimePicker;
    DirectoryEditLibXML2Cache: TDirectoryEdit;
    EditKSeFInvGetNr: TEdit;
    EditKSeFInvHideNr: TEdit;
    EditKSeFInvHideReason: TEdit;
    EditKSeFInvShowNr: TEdit;
    EditKSeFInvShowReason: TEdit;
    EditKSeFInvStatNr: TEdit;
    EditEDBNrRef: TEdit;
    EditJPKBNrRef: TEdit;
    EditJPKPImie: TEdit;
    EditEDPNazwisko: TEdit;
    EditJPKPNazwisko: TEdit;
    EditEDPNIP: TEdit;
    EditEDPImie: TEdit;
    EditJPKPNIP: TEdit;
    EditPKCS11PIN: TEdit;
    EditViesReqVatNum: TEdit;
    EditViesTraderCity: TEdit;
    EditViesTraderCompanyType: TEdit;
    EditViesTraderName: TEdit;
    EditViesTraderPostalCode: TEdit;
    EditViesTraderStreet: TEdit;
    EditViesVatNum: TEdit;
    FileNameEditKSeFGetFN: TFileNameEdit;
    FileNameEditKSeFInvSend: TFileNameEdit;
    FileNameEditLibExslt: TFileNameEdit;
    FileNameEditLibXlst: TFileNameEdit;
    FileNameEditLibXML2: TFileNameEdit;
    FileNameEditJPKBPlikWyj: TFileNameEdit;
    FileNameEditJPKBIU: TFileNameEdit;
    FileNameEditJPKBEnc: TFileNameEdit;
    FileNameEditJPKPAEnc: TFileNameEdit;
    FileNameEditJPKPCInitUpload: TFileNameEdit;
    FileNameEditJPKPAInitUpload: TFileNameEdit;
    FileNameEditJPKPCWej: TFileNameEdit;
    FileNameEditJPKPCEnc: TFileNameEdit;
    FileNameEditJPKPAWej: TFileNameEdit;
    FileNameEditJPKRSAProd: TFileNameEdit;
    FileNameEditJPKRSATest: TFileNameEdit;
    FileNameEditEDBPlikWej: TFileNameEdit;
    FileNameEditEDBPlikWyj: TFileNameEdit;
    FileNameEditEDPCWej: TFileNameEdit;
    FileNameEditEDPAWej: TFileNameEdit;
    FileNameEditEDPCWyj: TFileNameEdit;
    FileNameEditEDPAWyj: TFileNameEdit;
    FileNameEditLibPKCS11: TFileNameEdit;
    FileNameEditXMLTransDst: TFileNameEdit;
    FileNameEditXMLTransSrc: TFileNameEdit;
    FileNameEditXMLVer: TFileNameEdit;
    FloatSpinEditEDPKwota: TFloatSpinEdit;
    FloatSpinEditJPKPKwota: TFloatSpinEdit;
    GroupBox1: TGroupBox;
    GroupBox21: TGroupBox;
    GroupBox22: TGroupBox;
    GroupBox23: TGroupBox;
    GroupBox24: TGroupBox;
    GroupBox25: TGroupBox;
    GroupBox26: TGroupBox;
    GroupBox27: TGroupBox;
    GroupBox31: TGroupBox;
    GroupBox5: TGroupBox;
    GroupBox6: TGroupBox;
    GroupBox7: TGroupBox;
    GroupBox2: TGroupBox;
    GroupBox3: TGroupBox;
    GroupBox4: TGroupBox;
    GroupBoxLibXML2Par: TGroupBox;
    Label1: TLabel;
    Label10: TLabel;
    Label11: TLabel;
    Label115: TLabel;
    Label116: TLabel;
    Label117: TLabel;
    Label118: TLabel;
    Label119: TLabel;
    Label12: TLabel;
    Label122: TLabel;
    Label123: TLabel;
    Label124: TLabel;
    Label125: TLabel;
    Label126: TLabel;
    Label127: TLabel;
    Label128: TLabel;
    Label129: TLabel;
    Label13: TLabel;
    Label130: TLabel;
    Label131: TLabel;
    Label132: TLabel;
    Label133: TLabel;
    Label134: TLabel;
    Label135: TLabel;
    Label136: TLabel;
    Label137: TLabel;
    Label138: TLabel;
    Label139: TLabel;
    Label140: TLabel;
    Label141: TLabel;
    Label16: TLabel;
    Label14: TLabel;
    Label15: TLabel;
    Label17: TLabel;
    Label18: TLabel;
    Label19: TLabel;
    Label2: TLabel;
    Label20: TLabel;
    Label21: TLabel;
    Label22: TLabel;
    Label23: TLabel;
    Label24: TLabel;
    Label25: TLabel;
    Label26: TLabel;
    Label27: TLabel;
    Label28: TLabel;
    Label29: TLabel;
    Label3: TLabel;
    Label30: TLabel;
    Label31: TLabel;
    Label32: TLabel;
    Label33: TLabel;
    Label34: TLabel;
    Label35: TLabel;
    Label36: TLabel;
    Label37: TLabel;
    Label38: TLabel;
    Label39: TLabel;
    Label4: TLabel;
    Label40: TLabel;
    Label41: TLabel;
    Label42: TLabel;
    Label43: TLabel;
    Label44: TLabel;
    Label45: TLabel;
    Label46: TLabel;
    Label47: TLabel;
    Label48: TLabel;
    Label49: TLabel;
    Label5: TLabel;
    Label50: TLabel;
    Label51: TLabel;
    Label52: TLabel;
    Label53: TLabel;
    Label54: TLabel;
    Label6: TLabel;
    Label69: TLabel;
    Label7: TLabel;
    Label70: TLabel;
    Label71: TLabel;
    Label72: TLabel;
    Label8: TLabel;
    Label9: TLabel;
    ListViewObj: TListView;
    MemoLog: TMemo;
    Panel5: TPanel;
    Panel6: TPanel;
    Panel7: TPanel;
    RadioGroupXMLVal: TRadioGroup;
    ScrollBox5: TScrollBox;
    Splitter2: TSplitter;
    StringGrid1: TStringGrid;
    ListViewCert: TListView;
    PageControl1: TPageControl;
    Panel1: TScrollBox;
    Panel2: TPanel;
    Panel3: TPanel;
    Splitter1: TSplitter;
    TabSheetVies: TTabSheet;
    TabSheetXMLVer: TTabSheet;
    TabSheetPKCS11: TTabSheet;
    TabSheetKSeFFaktury: TTabSheet;
    TabSheetJPKBramka: TTabSheet;
    TabSheetJPKPodpisAut: TTabSheet;
    TabSheetJPKPodpisCert: TTabSheet;
    TabSheetEDekBramka: TTabSheet;
    TabSheetEDekPodpisAut: TTabSheet;
    TabSheetEDekPodpisCert: TTabSheet;
    TabSheetCert: TTabSheet;
    TabSheetSetup: TTabSheet;
    procedure ButtonCertLoadFromFileClick(Sender: TObject);
    procedure ButtonObjCountClick(Sender: TObject);
    procedure ButtonCertReloadClick(Sender: TObject);
    procedure ButtonEDBUPOClick(Sender: TObject);
    procedure ButtonEDBWyslijClick(Sender: TObject);
    procedure ButtonEdekPodpiszAutClick(Sender: TObject);
    procedure ButtonEdekPodpiszCertClick(Sender: TObject);
    procedure ButtonCertWybierzClick(Sender: TObject);
    procedure ButtonJPKBUPOClick(Sender: TObject);
    procedure ButtonJPKBWyslijClick(Sender: TObject);
    procedure ButtonJPKPodpiszAutClick(Sender: TObject);
    procedure ButtonJPKPodpiszCertClick(Sender: TObject);
    procedure ButtonObjClearClick(Sender: TObject);
    procedure ButtonObjShowClick(Sender: TObject);
    procedure ButtonPKCS11InfoClick(Sender: TObject);
    procedure ButtonPKCS11SesCloseClick(Sender: TObject);
    procedure ButtonPKCS11SesInfoClick(Sender: TObject);
    procedure ButtonPKCS11SesLoginClick(Sender: TObject);
    procedure ButtonPKCS11SesLogoutClick(Sender: TObject);
    procedure ButtonPKCS11SesStartClick(Sender: TObject);
    procedure ButtonPKCS11SlotsClick(Sender: TObject);
    procedure ButtonShowCertClick(Sender: TObject);
    procedure ButtonSetupClick(Sender: TObject);
    procedure ButtonViesCheckStatusClick(Sender: TObject);
    procedure ButtonViesVatCheckClick(Sender: TObject);
    procedure ButtonXMLTransAddClick(Sender: TObject);
    procedure ButtonXMLTransClick(Sender: TObject);
    procedure ButtonXMLVerAddClick(Sender: TObject);
    procedure ButtonXMLVerClick(Sender: TObject);
    procedure FileNameEditEDPAWejAcceptFileName(Sender: TObject;
      var Value: String);
    procedure FileNameEditEDPCWejAcceptFileName(Sender: TObject;
      var Value: String);
    procedure FileNameEditJPKPCWejAcceptFileName(Sender: TObject;
      var Value: String);
    procedure FileNameEditXMLTransSrcAcceptFileName(Sender: TObject;
      var Value: String);
    procedure FormClose(Sender: TObject; var CloseAction: TCloseAction);
    procedure FormCreate(Sender: TObject);
    procedure FormDestroy(Sender: TObject);
    procedure ListViewObjDblClick(Sender: TObject);
    procedure RadioGroupXMLValClick(Sender: TObject);
  private
    procedure ObjAdd(AObj: TObject);
    procedure SetupValidator;
    procedure SetupTrans;
    procedure SetupLXML;
  public
    Signer: TlgoCertificateSigner;
    Certyfikaty: TlgoCertificates;
    XAdES: TlgoXAdES;
    EDek: TlgoEDeklaracja;
    JPK: TlgoJPK;
    HTTPClient: TlgoHTTPClient;
    JPKRSAProd, JPKRSATest: TlgoRSAPublicKey;

    XValidator: TlgoXMLValidator;
    XTrans: TlgoXMLXSLTransformation;

    procedure Debug(ATekst: String; ALinia: Boolean = False);
    procedure Debug(ATekst: String; ADane: array of const);
    procedure DebugCert(ACertyfikat: TlgoCertificate);
    procedure DebugAuth(AImie, ANazwisko, ANIP: String; ADataU: TDate; AKwota: Currency);
    //procedure DebugJPKItem(const AJPKItem: TlgJPKItem);

    //procedure DebugKSeFResponse(AResp: TKSeFResponse);

    procedure LoadCertList;
    procedure UpdateCertList;
  end;

var
  Form1: TForm1;

implementation

{$R *.lfm}

uses
  Rtti, DateUtils, uFormKSeFObj, Unit3, Unit4, TypInfo, LCLIntf;

procedure QuickSave(const APlik, ADane: String); overload;
var
  FS: TFileStream = nil;
begin
  try
    FS := TFileStream.Create(APlik, fmCreate);
    FS.Write(ADane[1], Length(ADane));
  finally
    FS.Free;
  end;
end;

procedure QuickSave(const APlik: String; const ADane: TBytes); overload;
var
  FS: TFileStream = nil;
begin
  try
    FS := TFileStream.Create(APlik, fmCreate);
    FS.Write(ADane[0], Length(ADane));
  finally
    FS.Free;
  end;
end;

function QuickLoad(const APlik: String): String;
var
  FS: TFileStream = nil;
begin
  try
     FS := TFileStream.Create(APlik, fmOpenRead);
     SetLength(Result, FS.Size);
     FS.Read(Result[1], FS.Size);
  finally
    FS.Free;
  end;
end;

{ TForm1 }

procedure TForm1.FormCreate(Sender: TObject);
var
  SL: TStringList;
begin
  {$IF DECLARED(LIBGOVPL_DYNAMIC)}
  if not LoadLibGovPl then
  begin
    MessageDlg('Nie można załadować bibliteki ' + LGP_LIBNAME, mtError, [mbOK], 0);
    ButtonSetup.Enabled := False;
    Exit;
  end;
  {$ENDIF}
  lgplInit;
  Debug('lgplVersion: ' + IntToHex(lgplVersion()));
  SL := TStringList.Create;
  SL.Delimiter := ';';
  SL.DelimitedText := lgplListDrivers(LGP_CLSTYPE_HTTP_CLIENT);
  ComboBoxHTTPCli.Items.AddStrings(SL);
  SL.DelimitedText := lgplListDrivers(LGP_CLSTYPE_RAND_GENERATOR);
  ComboBoxRandGen.Items.AddStrings(SL);
  SL.DelimitedText := lgplListDrivers(LGP_CLSTYPE_BASE64_ENCODER);
  ComboBoxBase64.Items.AddStrings(SL);
  SL.DelimitedText := lgplListDrivers(LGP_CLSTYPE_MD5_HASH);
  ComboBoxMD5.Items.AddStrings(SL);
  SL.DelimitedText := lgplListDrivers(LGP_CLSTYPE_SHA1_HASH);
  ComboBoxSHA1.Items.AddStrings(SL);
  SL.DelimitedText := lgplListDrivers(LGP_CLSTYPE_SHA256_HASH);
  ComboBoxSHA256.Items.AddStrings(SL);
  SL.DelimitedText := lgplListDrivers(LGP_CLSTYPE_AES256_ENC);
  ComboBoxAES256.Items.AddStrings(SL);
  SL.DelimitedText := lgplListDrivers(LGP_CLSTYPE_CERT_SIGNER);
  ComboBoxSign.Items.AddStrings(SL);
  SL.DelimitedText := lgplListDrivers(LGP_CLSTYPE_EDEK_GATE);
  ComboBoxEDek.Items.AddStrings(SL);
  SL.DelimitedText := lgplListDrivers(LGP_CLSTYPE_XML_C14N);
  ComboBoxXMLC14N.Items.AddStrings(SL);
  SL.DelimitedText := lgplListDrivers(LGP_CLSTYPE_XML_READER);
  ComboBoxXMLRead.Items.AddStrings(SL);
  SL.DelimitedText := lgplListDrivers(LGP_CLSTYPE_ZIPPRE);
  ComboBoxZip.Items.AddStrings(SL);
  SL.DelimitedText := lgplListDrivers(LGP_CLSTYPE_RSA_ENC);
  ComboBoxRSAEnc.Items.AddStrings(SL);
  SL.Free;
  if ComboBoxHTTPCli.Items.Count > 0 then
    ComboBoxHTTPCli.ItemIndex := 0;
  if ComboBoxRandGen.Items.Count > 0 then
    ComboBoxRandGen.ItemIndex := 0;
  if ComboBoxBase64.Items.Count > 0 then
    ComboBoxBase64.ItemIndex := 0;
  if ComboBoxMD5.Items.Count > 0 then
    ComboBoxMD5.ItemIndex := 0;
  if ComboBoxSHA1.Items.Count > 0 then
    ComboBoxSHA1.ItemIndex := 0;
  if ComboBoxSHA256.Items.Count > 0 then
    ComboBoxSHA256.ItemIndex := 0;
  if ComboBoxAES256.Items.Count > 0 then
    ComboBoxAES256.ItemIndex := 0;
  if ComboBoxSign.Items.Count > 0 then
    ComboBoxSign.ItemIndex := 0;
  if ComboBoxEDek.Items.Count > 0 then
    ComboBoxEDek.ItemIndex := 0;
  if ComboBoxXMLC14N.Items.Count > 0 then
    ComboBoxXMLC14N.ItemIndex := 0;
  if ComboBoxXMLRead.Items.Count > 0 then
    ComboBoxXMLRead.ItemIndex := 0;
  if ComboBoxZip.Items.Count > 0 then
    ComboBoxZip.ItemIndex := 0;
  if ComboBoxRSAEnc.Items.Count > 0 then
    ComboBoxRSAEnc.ItemIndex := 0;
  PageControl1.ActivePageIndex := 0;
  DirectoryEditLibXML2Cache.Directory := IncludeTrailingPathDelimiter(ExtractFileDir(Application.ExeName)) + 'cache';
end;

procedure TForm1.FormDestroy(Sender: TObject);
begin
  if Assigned(JPK) then
    JPK.Free;
  if Assigned(EDek) then
    EDek.Free;
  if Assigned(XAdES) then
    XAdES.Free;
  if Assigned(Certyfikaty) then
    Certyfikaty.Free;
  if Assigned(Signer) then
    Signer.Free;
  if Assigned(HTTPClient) then
    HTTPClient.Free;
  if Assigned(JPKRSAProd) then
    JPKRSAProd.Free;
  if Assigned(JPKRSATest) then
    JPKRSATest.Free;
  if Assigned(XValidator) then
    XValidator.Free;
  if Assigned(XTrans) then
    XTrans.Free;
 {$IF DECLARED(LIBGOVPL_DYNAMIC)}
 if (LibGovPl4Handle <> NilHandle) and (lgplExit <> nil) then
 {$IFEND}
 if lgpDbgObjectCount > 0 then
   MessageDlg('Liczba pozostawionych obiektów: ' + IntToStr(lgpDbgObjectCount), mtError, [mbOK], 0);
 lgplExit;
end;

procedure TForm1.ListViewObjDblClick(Sender: TObject);
begin
  ButtonObjShowClick(nil);
end;

procedure TForm1.RadioGroupXMLValClick(Sender: TObject);
begin
  GroupBoxLibXML2Par.Enabled := RadioGroupXMLVal.ItemIndex = 1;
end;

procedure TForm1.ObjAdd(AObj: TObject);
var
  I: TListItem;
begin
  I := ListViewObj.Items.Add;
  I.Caption := AObj.ClassName;
  I.Data := AObj;
end;

procedure TForm1.SetupValidator;
const
  VALCLS: array[0..1] of UTF8String = ('TlgMSXMLValidator', 'TlgLibXML2Validator');
begin
  if Assigned(XValidator) and ((SameText(XValidator.ObjClassName, VALCLS[0]) and (RadioGroupXMLVal.ItemIndex = 1))
    or (SameText(XValidator.ObjClassName, VALCLS[1]) and (RadioGroupXMLVal.ItemIndex = 0))) then
    FreeAndNil(XValidator);
  if not Assigned(XValidator) then
      XValidator := TlgoXMLValidator.Create(VALCLS[RadioGroupXMLVal.ItemIndex]);
  if RadioGroupXMLVal.ItemIndex = 1 then
    SetupLXML;
end;

procedure TForm1.SetupTrans;
const
  TRNCLS: array[0..1] of UTF8String = ('TlgMSXMLXSLTransformation', 'TlgLibXML2XSLTransformation');
begin
  if Assigned(XTrans) and ((SameText(XTrans.ObjClassName, TRNCLS[0]) and (RadioGroupXMLVal.ItemIndex = 1))
    or (SameText(XTrans.ObjClassName, TRNCLS[1]) and (RadioGroupXMLVal.ItemIndex = 0))) then
    FreeAndNil(XTrans);
  if not Assigned(XTrans) then
      XTrans := TlgoXMLXSLTransformation.Create(TRNCLS[RadioGroupXMLVal.ItemIndex]);
  if RadioGroupXMLVal.ItemIndex = 1 then
    SetupLXML;
end;

procedure TForm1.SetupLXML;
begin
  TlgoLibXML2Backend.CacheExternals := CheckBoxLibXML2Cache.Checked;
  TlgoLibXML2Backend.CacheDir := DirectoryEditLibXML2Cache.Directory;
  if not DirectoryExists(DirectoryEditLibXML2Cache.Directory) then
    CreateDir(DirectoryEditLibXML2Cache.Directory);
  TlgoLibXML2Backend.HTTPClient := HTTPClient;
end;

procedure TForm1.Debug(ATekst: String; ALinia: Boolean);
begin
  if ALinia then
    MemoLog.Append('-------------------------------');
  MemoLog.Append(ATekst);
end;

procedure TForm1.Debug(ATekst: String; ADane: array of const);
begin
  MemoLog.Append(Format(ATekst, ADane));
end;

procedure TForm1.DebugCert(ACertyfikat: TlgoCertificate);
var
  K: TlgoCertificateKeyUsage;
begin
  MemoLog.Append('Certyfikat (' + ACertyfikat.ObjClassName + ')');
  MemoLog.Append('  Nr seryjny: ' + ACertyfikat.SerialNoDec + ' (' + ACertyfikat.SerialNoHex + ')');
  MemoLog.Append('  Nazwa: ' + ACertyfikat.DisplayName);
  MemoLog.Append('  Ważny od ' + DateTimeToStr(ACertyfikat.ValidFrom) + ' do ' + DateTimeToStr(ACertyfikat.ValidTo));
  MemoLog.Append('  Podmiot: ' + ACertyfikat.Subject);
  MemoLog.Append('  Wydawca: ' + ACertyfikat.Issuer);
  MemoLog.Append('  Rodzaj podpisu: ' + ACertyfikat.Signature);
  K := ACertyfikat.KeyUsage;
  MemoLog.Append('  Użycie: ' + SetToString(PTypeInfo(TypeInfo(TlgoCertificateKeyUsage)), @K));
  MemoLog.Append('  Algorytm klucza publicznego: ' + ACertyfikat.PublicKeyAlgorithm);
end;

procedure TForm1.DebugAuth(AImie, ANazwisko, ANIP: String; ADataU: TDate;
  AKwota: Currency);
begin
  MemoLog.Append('Dane autoryzujące:');
  MemoLog.Append('  NIP: ' + ANIP);
  MemoLog.Append('  Imię: ' + AImie);
  MemoLog.Append('  Nazwisko: ' + ANazwisko);
  MemoLog.Append('  Data urodzenia: ' + DateToStr(ADataU));
  MemoLog.Append('  Kwota: ' + CurrToStr(AKwota));
end;

{procedure TForm1.DebugJPKItem(const AJPKItem: TlgJPKItem);
var
  S: String;
begin
  Debug('JPKItem:');

  if Assigned(AJPKItem.InputStream) then
    S := AJPKItem.InputStream.ClassName
  else
    S := 'nil';
  Debug('  InputStream: ' + S);

  if Assigned(AJPKItem.EncryptedStream) then
    S := AJPKItem.EncryptedStream.ClassName
  else
    S := 'nil';
  Debug('  EncryptedStream: ' + S);


end;}

{procedure TForm1.DebugKSeFResponse(AResp: TKSeFResponse);
var
  RttiCtx: TRttiContext;
  Level: Integer = 0;
procedure DumpClass(AObj: TObject);
var
  RT: TRttiType;
  PR: TRttiProperty;
  Line, S: String;
  V: TValue;
begin
  Inc(Level);
  RT := RttiCtx.GetType(AObj.ClassType);
  RT.GetProperties;
  for PR in RT.GetProperties do
  begin
    V := PR.GetValue(AObj);
    WriteStr(S, PR.PropertyType.TypeKind);
    Line := StringOfChar(' ', Level) + PR.Name + ':' + S + '=';
    if PR.PropertyType.TypeKind = tkClass then
    begin
      Debug(Line + V.AsObject.ClassName);
      DumpClass(V.AsObject);
    end
    else
    begin
      case PR.PropertyType.TypeKind of
        tkFloat: begin
          if SameText(PR.PropertyType.Name, 'TDateTime') or SameText(PR.PropertyType.Name, 'TDate') then
            Line := Line + DateTimeToStr(V.AsExtended)
          else
            Line := Line + FloatToStr(V.AsExtended);
        end;
        else
          Line := Line + V.ToString;
      end;
      Debug(Line);
    end;
  end;
  Dec(Level);
end;

begin
  RttiCtx := TRttiContext.Create;
  Debug(AResp.ClassName + '=');
  DumpClass(AResp);
  RttiCtx.Free;
end;}

procedure TForm1.LoadCertList;
begin
  Debug('Pobieranie listy certyfikatów', True);
  if Assigned(Certyfikaty) then
    Certyfikaty.Free;
  Certyfikaty := Signer.List;
  UpdateCertList;
end;

procedure TForm1.UpdateCertList;
var
  I: Integer;
  LI: TListItem;
  S: String;
  K: TlgoCertificateKeyUsage;
begin
  ListViewCert.Items.Clear;
  ComboBoxEdekCert.Items.Clear;
  ComboBoxJPKCert.Items.Clear;
  ComboBoxPKCS11Cert.Items.Clear;

  for I := 0 to Certyfikaty.Count - 1 do
  begin
    Debug('Certyfikat nr ' + IntToStr(I));
    DebugCert(Certyfikaty[I]);
    with Certyfikaty[I] do
    begin
      LI := ListViewCert.Items.Add;
      LI.Caption := IntToStr(I);
      LI.SubItems.Add(DisplayName);
      LI.SubItems.Add(DateToStr(ValidFrom));
      LI.SubItems.Add(DateToStr(ValidTo));
      LI.SubItems.Add(SerialNoDec);
      LI.SubItems.Add(Issuer);
      LI.SubItems.Add(Subject);
      K := KeyUsage;
      LI.SubItems.Add(SetToString(PTypeInfo(TypeInfo(TlgoCertificateKeyUsage)), @K));

      S := DisplayName + ' (' + DateToStr(ValidFrom) + ' - ' + DateToStr(ValidTo) + ')';
      ComboBoxEdekCert.Items.Add(S);
      ComboBoxJPKCert.Items.Add(S);
      ComboBoxPKCS11Cert.Items.Add(S);
    end;
  end;
end;

procedure TForm1.ButtonSetupClick(Sender: TObject);
const
  PKCS11LIBCLASS = 'TlgPKCS11CertificateSigner';
var
  FS: TFileStream = nil;
begin
  if SameText(ComboBoxSign.Text, PKCS11LIBCLASS) and (FileNameEditLibPKCS11.FileName = '') then
  begin
    MessageDlg('Wprowadź nazwę pliku biblioteki PKCS#11', mtInformation, [mbOK], 0);
    Exit;
  end;
  if not Assigned(Signer) and (ComboBoxSign.ItemIndex >= 0) then
  begin
    Signer := lgoCreateSigner(ComboBoxSign.Text);
    if SameText(Signer.ObjClassName, PKCS11LIBCLASS) then
    begin
      try
        TlgoPKCS11CertificateSigner(Signer).LoadLibrary(FileNameEditLibPKCS11.FileName);
      except
        on E: Exception do
        begin
          MessageDlg('Wystąpił błąd podczas próby załadowania biblioteki PKCS#11', mtError, [mbOK], 0);
          FreeAndNil(Signer);
          Exit;
        end;
      end;
    end;
    if SameText(Signer.ObjClassName, 'TlgCNGCertificateSigner') then
      lgoCheckResult(lgpCNGCertificateSigner_SetHWnd(Signer.ExtObject, Self.Handle));
  end;

  if ComboBoxHTTPCli.ItemIndex >= 0 then
    HTTPClient := TlgoHTTPClient.Create(ComboBoxHTTPCli.Text);

  XAdES := TlgoXAdES.Create;
  EDek := TlgoEDeklaracja.Create;
  JPK := TlgoJPK.Create;

  with XAdES do
  begin
    if ComboBoxSHA1.ItemIndex >= 0 then
      SHA1HashClass := ComboBoxSHA1.Text;
    if ComboBoxSHA256.ItemIndex >= 0 then
      SHA256HashClass := ComboBoxSHA256.Text;
    if ComboBoxBase64.ItemIndex >= 0 then
      Base64EncoderClass := ComboBoxBase64.Text;
    Signer := Self.Signer;
    SignType := TlgoSignHashType(ComboBoxXAdESSHA.ItemIndex);
    IncludeSigningTime := CheckBoxXAdESCzas.Checked;
  end;

  with EDek do
  begin
    XAdES := Self.XAdES;
    if ComboBoxXMLC14N.ItemIndex >= 0 then
      XMLCanonizator := ComboBoxXMLC14N.Text;
    if ComboBoxEDek.ItemIndex >= 0 then
    begin
      EDekGate := ComboBoxEDek.Text;
      if UpperCase(EDekGate) = UpperCase('TlgWSTEDekGate') then
      begin
        lgoCheckResult(lgpWST_RegisterTransport());
        lgoCheckResult(lgpWST_SetHTTPClient(Self.HTTPClient.ExtObject));
      end;
    end;
    Canonization := CheckBoxEDekC14N.Checked and (XMLCanonizator <> '');
  end;

  with JPK do
  begin
    XAdES := Self.XAdES;
    HTTPClient := Self.HTTPClient;
    if ComboBoxBase64.ItemIndex >= 0 then
      Base64EncoderClass := ComboBoxBase64.Text;
    if ComboBoxAES256.ItemIndex >= 0 then
      AES256EncryptClass := ComboBoxAES256.Text;
    if ComboBoxMD5.ItemIndex >= 0 then
      MD5HashClass := ComboBoxMD5.Text;
    if ComboBoxSHA256.ItemIndex >= 0 then
      SHA256HashClass := ComboBoxSHA256.Text;
    if ComboBoxZip.ItemIndex >= 0 then
      ZipperClass := ComboBoxZip.Text;
    //if ComboBoxRSAEnc.ItemIndex >= 0 then
    //  RSAEncryptClass := ComboBoxRSAEnc.Text;
    if ComboBoxRandGen.ItemIndex >= 0 then
      RandomGeneratorClass := ComboBoxRandGen.Text;
    if ComboBoxXMLRead.ItemIndex >= 0 then
      XMLReaderClass := ComboBoxXMLRead.Text;
    try
      FS := TFileStream.Create(FileNameEditJPKRSAProd.FileName, fmOpenRead);
      JPKRSAProd := TlgoRSAPublicKey.CreateKey(ComboBoxRSAEnc.Text, FS);
    finally
      if Assigned(FS) then
        FreeAndNil(FS);
    end;
    try
      FS := TFileStream.Create(FileNameEditJPKRSATest.FileName, fmOpenRead);
      JPKRSATest := TlgoRSAPublicKey.CreateKey(ComboBoxRSAEnc.Text, FS);
    finally
      if Assigned(FS) then
        FreeAndNil(FS);
    end;
    RSAKeyProd := JPKRSAProd;
    RSAKeyTest := JPKRSATest;
  end;

  if FileNameEditLibXML2.FileName <> '' then
    if not TlgoLibXML2Backend.LoadLibXML(FileNameEditLibXML2.FileName) then
      MessageDlg('Nie można zładować biblioteki: ' + FileNameEditLibXML2.FileName,
        mtError, [mbOK], 0);
  if (FileNameEditLibXlst.FileName <> '') or (FileNameEditLibExslt.FileName <> '')  then
    if not TlgoLibXML2Backend.LoadLibXSLT(FileNameEditLibXlst.FileName, FileNameEditLibExslt.FileName) then
      MessageDlg('Nie można załadować biblioteki libxslt lub libexslt.', mtError, [mbOK], 0);

  LoadCertList;

  TabSheetSetup.Enabled := False;
  TabSheetCert.TabVisible := True;
  TabSheetEDekPodpisCert.TabVisible := True;
  TabSheetEDekPodpisAut.TabVisible := True;
  TabSheetEDekBramka.TabVisible := True;
  TabSheetJPKPodpisCert.TabVisible := True;
  TabSheetJPKPodpisAut.TabVisible := True;
  TabSheetJPKBramka.TabVisible := True;
  if Signer is TlgoPKCS11CertificateSigner then
    TabSheetPKCS11.TabVisible := True;
  TabSheetXMLVer.TabVisible := True;
  RadioGroupXMLValClick(nil);
  TabSheetVies.TabVisible := True;

  Debug('XAdES', True);
  Debug('Base64EncoderClass: ' + XAdES.SHA1HashClass);
  Debug('Base64EncoderClass: ' + XAdES.SHA256HashClass);
  Debug('Base64EncoderClass: ' + XAdES.Base64EncoderClass);
  Debug('EDek', True);
  Debug('XMLCanonizator: ' + EDek.XMLCanonizator);
  Debug('EDekGate: ' + EDek.EDekGate);
  Debug('JPK', True);
  Debug('Base64EncoderClass: ' + JPK.Base64EncoderClass);
  Debug('AES256EncryptClass: ' + JPK.AES256EncryptClass);
  Debug('MD5HashClass: ' + JPK.MD5HashClass);
  Debug('SHA256HashClass: ' + JPK.SHA256HashClass);
  Debug('ZipperClass: ' + JPK.ZipperClass);
  //Debug('RSAEncryptClass: ' + JPK.RSAEncryptClass);
  Debug('RandomGeneratorClass: ' + JPK.RandomGeneratorClass);
  Debug('XMLReaderClass: ' + JPK.XMLReaderClass);
  if Signer is TlgoPKCS11CertificateSigner then
    ButtonPKCS11InfoClick(nil);
end;

procedure TForm1.ButtonViesCheckStatusClick(Sender: TObject);
var
  Resp: TlgoViesStatusInformationResponse;
  I: Integer;
begin
  Debug('VIES - Sprawdź status usługi', True);
  try
    Resp := TlgoViesService.CheckStatus(HTTPClient);
    Debug('VoW dostępne: ' + BoolToStr(Resp.VowAvaiable, 'Tak', 'Nie'));
    Debug('Liczba krajów: ' + IntToStr(Resp.Countries.Count));
    for I := 0 to Resp.Countries.Count - 1 do
      Debug('  ' + Resp.Countries.Items[I].CountryCode + ': ' + lgoViesAvailabilityToStr(Resp.Countries.Items[I].Availability));
    Resp.Free;
  except
    on E: Exception do
    begin
      Debug('Błąd podzas sprawdzania VIES (%s): %s', [E.ClassName, E.Message]);
      MessageDlg(Format('Błąd podzas sprawdzania VIES (%s): %s', [E.ClassName, E.Message]), mtError, [mbOK], 0);
    end;
  end;
end;

procedure TForm1.ButtonViesVatCheckClick(Sender: TObject);
var
  Resp: TlgoViesCheckVatResponse;
  S: String;
begin
  Debug('VIES - Sprawdź VAT' + specialize IfThen<String>(Sender = ButtonViesVatTestService, ' (TEST)', ''), True);
  try
    if Sender = ButtonViesVatTestService then
      Resp := TlgoViesService.CheckVatTestService(HTTPClient, ComboBoxViesCountry.Text, EditViesVatNum.Text,
        ComboBoxViesReqCountry.Text, EditViesReqVatNum.Text, EditViesTraderName.Text,
        EditViesTraderStreet.Text, EditViesTraderPostalCode.Text, EditViesTraderCity.Text,
        EditViesTraderCompanyType.Text)
    else
      Resp := TlgoViesService.CheckVatNumber(HTTPClient, ComboBoxViesCountry.Text, EditViesVatNum.Text,
        ComboBoxViesReqCountry.Text, EditViesReqVatNum.Text, EditViesTraderName.Text,
        EditViesTraderStreet.Text, EditViesTraderPostalCode.Text, EditViesTraderCity.Text,
        EditViesTraderCompanyType.Text);
    Debug('Odpowiedź:');
    Debug('  Kod kraju: ' + Resp.CountryCode);
    Debug('  Nr VAT: ' + Resp.VatNumber);
    Debug('  Data żądania: ' + DateTimeToStr(Resp.RequestDate));
    Debug('  Prawidłowy: ' + BoolToStr(Resp.Valid, 'Tak', 'Nie'));
    Debug('  Identyfikator żądania: ' + Resp.RequestIdentifier);
    Debug('  Nazwa: ' + Resp.Name);
    Debug('  Adres: ' + Resp.Address);
    Debug('  Nazwa handlowa: ' + Resp.TraderName);
    Debug('  Ulica: ' + Resp.TraderStreet);
    Debug('  Kod poczt.: ' + Resp.TraderPostalCode);
    Debug('  Miejscowość: ' + Resp.TraderCity);
    Debug('  Rodzaj firmy: ' + Resp.TraderCompanyType);
    WriteStr(S, Resp.TraderNameMatch);
    Debug('  Dopasowanie nazwy: ' + S);
    WriteStr(S, Resp.TraderStreetMatch);
    Debug('  Dopasowanie ulicy: ' + S);
    WriteStr(S, Resp.TraderPostalCodeMatch);
    Debug('  Dopasowanie kodu poczt.: ' + S);
    WriteStr(S, Resp.TraderCityMatch);
    Debug('  Dopasowanie miejscowości: ' + S);
    WriteStr(S, Resp.TraderCompanyTypeMatch);
    Debug('  Dopasowanie rodzaju: ' + S);
    Debug('  RawResponse: ' + Resp.RawResponse);
    Resp.Free;
  except
    on E: Exception do
    begin
      Debug('Błąd podzas sprawdzania VIES (%s): %s', [E.ClassName, E.Message]);
      MessageDlg(Format('Błąd podzas sprawdzania VIES (%s): %s', [E.ClassName, E.Message]), mtError, [mbOK], 0);
    end;
  end;
end;

procedure TForm1.ButtonXMLTransAddClick(Sender: TObject);
begin
  Debug('Dodawanie szablonu', True);
  SetupTrans;
  with TForm3.Create(Self) do
  begin
    if ShowModal = mrOK then
      XTrans.AddStyle(EditNS.Text, FileNameEditRes.FileName);
    Debug('Dodano szablon:');
    Debug('NS: ' + EditNS.Text);
    Debug('Zasób: ' + FileNameEditRes.FileName);
    Free;
  end;
end;

const
  RDRCLS: array[0..1] of UTF8String = ('TlgMSXMLReader', 'TlgLibXML2Reader');

procedure TForm1.ButtonXMLTransClick(Sender: TObject);
var
  XDoc: TlgoXMLReader = nil;
  FS: TFileStream = nil;
  Params: TlgoUTF8StringArray = nil;
  I: Integer;
begin
  SetupTrans;
  if (FileNameEditXMLTransSrc.FileName = '') or (FileNameEditXMLTransDst.FileName = '') then
  begin
    MessageDlg('Wprowadź nazwę pliku.', mtInformation, [mbOK], 0);
    Exit;
  end;
  Debug('Transformacja XML na podstawie XSLT', True);
  Debug('Plik wejściowy: ' + FileNameEditXMLTransSrc.FileName);
  try
    try
      for I := 1 to StringGrid1.RowCount - 1 do
        if (StringGrid1.Cells[0, I] <> '') and (StringGrid1.Cells[1, I] <> '') then
          Params := Concat(Params, [StringGrid1.Cells[0, I], StringGrid1.Cells[1, I]]);
      XDoc := TlgoXMLReader.CreateFromFile(RDRCLS[RadioGroupXMLVal.ItemIndex], FileNameEditXMLTransSrc.FileName);
      FS := TFileStream.Create(FileNameEditXMLTransDst.FileName, fmCreate);
      XTrans.Transform(XDoc, FS, Params);
      Debug('Zapisano do pliku: ' + FileNameEditXMLTransDst.FileName);
      if CheckBoxXMLTransOpen.Checked then
        OpenDocument(FileNameEditXMLTransDst.FileName);
    except
      on E: Exception do
      begin
        Debug('Błąd podzas transformacji XSLT (%s): %s', [E.ClassName, E.Message]);
        MessageDlg(Format('Błąd podzas transformacji XSLT (%s): %s', [E.ClassName, E.Message]), mtError, [mbOK], 0);
      end;
    end;
  finally
    if Assigned(FS) then
      FS.Free;
    if Assigned(XDoc) then
      XDoc.Free;
  end;
end;

procedure TForm1.ButtonXMLVerAddClick(Sender: TObject);
begin
  Debug('Dodawanie schematu', True);
  SetupValidator;
  with TForm3.Create(Self) do
  begin
    if ShowModal = mrOK then
      XValidator.AddSchema(EditNS.Text, FileNameEditRes.FileName);
    Debug('Dodano schemat:');
    Debug('NS: ' + EditNS.Text);
    Debug('Zasób: ' + FileNameEditRes.FileName);
    Free;
  end;
end;

procedure TForm1.ButtonXMLVerClick(Sender: TObject);
var
  Errors: TlgoXMLValidationErrors = nil;
  XDoc: TlgoXMLReader = nil;
  I: Integer;
begin
  if FileNameEditXMLVer.FileName = '' then
  begin
    MessageDlg('Wprowadź nazwę pliku do weryfikacji.', mtInformation, [mbOK], 0);
    Exit;
  end;
  Debug('Weryfikacja pliku', True);
  Debug('Plik: ' + FileNameEditXMLVer.FileName);
  SetupValidator;
  try
    try
      XDoc := TlgoXMLReader.CreateFromFile(RDRCLS[RadioGroupXMLVal.ItemIndex], FileNameEditXMLVer.FileName);
      if XValidator.Validate(XDoc, Errors) then
        Debug('Jest poprawny')
      else
      begin
        Debug('NIE jest poprawny');
        Debug('Błędy:');
        for I := 0 to Errors.Count - 1 do
        begin
          Debug('Nr błędu: ' + IntToStr(Errors.Items[I].ErrorCode));
          Debug('Linia: ' + IntToStr(Errors.Items[I].Line));
          Debug('Komunikat: ' + Errors.Items[I].Message);
          Debug('Element: ' + Errors.Items[I].Path);
          Debug('Sciezka: ' + Errors.Items[I].SimplePath);
          Debug('-------');
        end;
      end;
    except
      on E: Exception do
      begin
        Debug('Błąd podzas walidacji XML (%s): %s', [E.ClassName, E.Message]);
        MessageDlg(Format('Błąd podzas walidacji XML (%s): %s', [E.ClassName, E.Message]), mtError, [mbOK], 0);
      end;
    end;
  finally
    if Assigned(Errors) then
      Errors.Free;
    if Assigned(XDoc) then
      XDoc.Free;
  end;
end;

procedure TForm1.FileNameEditEDPAWejAcceptFileName(Sender: TObject;
  var Value: String);
begin
  FileNameEditEDPAWyj.FileName := Value + '.sig';
end;

procedure TForm1.FileNameEditEDPCWejAcceptFileName(Sender: TObject;
  var Value: String);
begin
  FileNameEditEDPCWyj.FileName := Value + '.sig';
end;

procedure TForm1.FileNameEditJPKPCWejAcceptFileName(Sender: TObject;
  var Value: String);
begin
  FileNameEditJPKPCEnc.FileName := Value + '.enc';
  FileNameEditJPKPCInitUpload.FileName := Value + '.iu.sig';
end;

procedure TForm1.FileNameEditXMLTransSrcAcceptFileName(Sender: TObject;
  var Value: String);
begin
  FileNameEditXMLTransDst.FileName := Value + '.html';
end;

procedure TForm1.FormClose(Sender: TObject; var CloseAction: TCloseAction);
begin
  ButtonObjClearClick(nil);
end;

procedure TForm1.ButtonShowCertClick(Sender: TObject);
begin
  Debug('Pokaz info o certyfikacie', True);
  if (ListViewCert.ItemIndex >= 0) and SameText(Certyfikaty[ListViewCert.ItemIndex].ObjClassName, 'TlgCNGCertificate') then
  begin
    DebugCert(Certyfikaty[ListViewCert.ItemIndex]);
    lgoCheckResult(lgpCNGCertificate_ShowCertificateInfo(Certyfikaty[ListViewCert.ItemIndex].Item, Self.Handle));
  end;
end;

procedure TForm1.ButtonCertWybierzClick(Sender: TObject);
var
  Cert: TlgOCertificate;
begin
  Debug('Wybierz certyfikat', True);
  Cert := Signer.UISelect;
  if Assigned(Cert) then
  begin
    DebugCert(Cert);
    if SameText(Cert.ObjClassName, 'TlgCNGCertificate') then
      lgoCheckResult(lgpCNGCertificate_ShowCertificateInfo(Cert.Item, Self.Handle));
    Cert.Free;
  end
  else
    Debug('Anulowano');
end;

procedure TForm1.ButtonJPKBUPOClick(Sender: TObject);
var
  Status: Integer;
  Opis, Szczegoly: UTF8String;
  UPO: UTF8String;
  Timestamp: UTF8String;
begin
  Debug('JPK - Sprawdź status / pobierz UPO', True);
  try
    Status := JPK.RequestUPO(EditJPKBNrRef.Text, TlgoEDekGateType(ComboBoxJPKBRodzBramUPO.ItemIndex),
      Opis, Szczegoly, UPO, Timestamp);
    Debug('Status: ' + IntToStr(Status));
    Debug('Opis: ' + Opis);
    Debug('Szczegóły: ' + Szczegoly);
    Debug('Timestamp: ' + Timestamp);
    if Status = 200 then
    begin
      QuickSave(FileNameEditJPKBPlikWyj.FileName, UPO);
      Debug('Pobrano UPO');
    end
    else
      Debug('Nie pobrano UPO');
  except
    on E: Exception do
    begin
      Debug('Błąd podzas sprawdzania statusu JPK (%s): %s', [E.ClassName, E.Message]);
      MessageDlg(Format('Błąd podzas sprawdzania statusu JPK (%s): %s', [E.ClassName, E.Message]), mtError, [mbOK], 0);
    end;
  end;
end;

procedure TForm1.ButtonJPKBWyslijClick(Sender: TObject);
var
  InitUpload: UTF8String;
  EncStream: TFileStream = nil;
  RefNo: UTF8String;
begin
  Debug('Wyślij JPK', True);
  try
    try
      Debug('Wczytywanie struktury InitUpload: ' + FileNameEditJPKBIU.FileName);
      InitUpload := QuickLoad(FileNameEditJPKBIU.FileName);

      Debug('Otwarcie strumienia z zaszyfrowanymi danymi: ' + FileNameEditJPKBEnc.FileName);
      EncStream := TFileStream.Create(FileNameEditJPKBEnc.FileName, fmOpenRead);

      Debug('Wysyłanie');
      JPK.Send(InitUpload, EncStream, RefNo, TlgoEDekGateType(ComboBoxJPKBRodzBram.ItemIndex),
        CheckBoxJPKBCert.Checked);

      EditJPKBNrRef.Text := RefNo;
      Debug('Wysłano plik JPK, ref no: ' + RefNo);
    except
      on E: Exception do
      begin
        Debug('Błąd podzas wysyłania JPK (%s): %s', [E.ClassName, E.Message]);
        MessageDlg(Format('Błąd podzas wysyłania JPK (%s): %s', [E.ClassName, E.Message]), mtError, [mbOK], 0);
      end;
    end;
  finally
    if Assigned(EncStream) then
      EncStream.Free;
  end;
end;

procedure TForm1.ButtonJPKPodpiszAutClick(Sender: TObject);
var
  IStream, OStream: TFileStream;
  S: String;
  InitUp: UTF8String;
begin
  IStream := nil;
  OStream := nil;
  Debug('Podpis JPK danymi autoryzującymi', True);
  try
    try
      Debug('Plik wejściowy: ' + FileNameEditJPKPAWej.FileName);
      IStream := TFileStream.Create(FileNameEditJPKPAWej.FileName, fmOpenRead);

      Debug('Plik wynikowy (enc. zip): ' + FileNameEditJPKPAEnc.FileName );
      OStream := TFileStream.Create(FileNameEditJPKPAEnc.FileName, fmCreate);

      Debug('Na żądanie (ad hoc): ' + BoolToStr(CheckBoxJPKPCAdHoc.Checked));

      WriteStr(S, TlgoEDekGateType(ComboBoxJPKPARodzBram.ItemIndex));
      Debug('Bramka (klucz rsa): ' + S);

      DebugAuth(EditJPKPImie.Text, EditJPKPNazwisko.Text, EditJPKPNIP.Text,
        DateTimePickerJPKPDataU.Date, FloatSpinEditJPKPKwota.Value);

      JPK.SignAuthData(EditJPKPNIP.Text, EditJPKPImie.Text, EditJPKPNazwisko.Text,
        DateTimePickerJPKPDataU.Date, FloatSpinEditJPKPKwota.Value,
        TlgoEDekGateType(ComboBoxJPKPARodzBram.ItemIndex), CheckBoxJPKPCAdHoc.Checked,
        IStream, OStream, InitUp);

      Debug('Podpisano');

      Debug('Zapis InitUpload do pliku: ' + FileNameEditJPKPCInitUpload.FileName);
      QuickSave(FileNameEditJPKPCInitUpload.FileName, InitUp);
    except
      on E: Exception do
      begin
        Debug('Błąd podzas podpisywaania (%s): %s', [E.ClassName, E.Message]);
        MessageDlg(Format('Błąd podzas podpisywaania (%s): %s', [E.ClassName, E.Message]), mtError, [mbOK], 0);
      end;
    end;
  finally
    if Assigned(IStream) then
      IStream.Free;
    if Assigned(OStream) then
      OStream.Free;
  end;
end;

procedure TForm1.ButtonJPKPodpiszCertClick(Sender: TObject);
var
  IStream, OStream: TFileStream;
  InitUp: UTF8String;
  S: String;
begin
  IStream := nil;
  OStream := nil;
  Debug('Podpis JPK certyfikatem', True);
  try
    try
      Debug('Plik wejściowy: ' + FileNameEditJPKPCWej.FileName);
      IStream := TFileStream.Create(FileNameEditJPKPCWej.FileName, fmOpenRead);

      Debug('Plik wynikowy (enc. zip): ' + FileNameEditJPKPCEnc.FileName );
      OStream := TFileStream.Create(FileNameEditJPKPCEnc.FileName, fmCreate);

      Debug('Na żądanie (ad hoc): ' + BoolToStr(CheckBoxJPKPCAdHoc.Checked));

      WriteStr(S, TlgoEDekGateType(ComboBoxJPKPCRodzBram.ItemIndex));
      Debug('Bramka (klucz rsa): ' + S);

      DebugCert(Certyfikaty[ComboBoxJPKCert.ItemIndex]);

      JPK.SignCertificate(Certyfikaty[ComboBoxJPKCert.ItemIndex],
        TlgoEDekGateType(ComboBoxJPKPCRodzBram.ItemIndex), CheckBoxJPKPCAdHoc.Checked,
        IStream, OStream, InitUp);
      Debug('Podpisano');

      Debug('Zapis InitUpload do pliku: ' + FileNameEditJPKPCInitUpload.FileName);
      QuickSave(FileNameEditJPKPCInitUpload.FileName, InitUp);
    except
      on E: EAbort do
      begin
        Debug('Anulowano');
        MessageDlg('Anulowano', mtInformation, [mbOK], 0);
      end;
      on E: Exception do
      begin
        Debug('Błąd podzas podpisywaania (%s): %s', [E.ClassName, E.Message]);
        MessageDlg(Format('Błąd podzas podpisywaania (%s): %s', [E.ClassName, E.Message]), mtError, [mbOK], 0);
      end;
    end;
  finally
    if Assigned(IStream) then
      IStream.Free;
    if Assigned(OStream) then
      OStream.Free;
  end;
end;

procedure TForm1.ButtonObjClearClick(Sender: TObject);
var
  I: TListItem;
begin
  while ListViewObj.Items.Count > 0 do
  begin
    I := ListViewObj.Items[0];
    if I.Data <> nil then
      TObject(I.Data).Free;
    ListViewObj.Items.Delete(0);
  end;
end;

procedure TForm1.ButtonObjShowClick(Sender: TObject);
begin
  if ListViewObj.Selected <> nil then
    ShowObject(TObject(ListViewObj.Selected.Data));
end;

procedure TForm1.ButtonPKCS11InfoClick(Sender: TObject);
begin
  Debug('Info o bibliotece PKCS11:', True);
  try
    with TlgoPKCS11CertificateSigner(Signer).GetInfo do
    begin
      Debug('Wersja Cryptokit: ' + CryptokitVersionStr);
      Debug('ID producenta: ' + ManufacturerID);
      Debug('Wersja biblioteki: ' + LibraryVersionStr);
      Debug('Opis biblioteki: ' + LibraryDescription);
      Free;
    end;
  except
    on E: Exception do
    begin
      Debug('Błąd podczas pobierania informacji o bibliotece PKCS11: ' + E.Message);
      MessageDlg('Błąd podczas pobierania informacji o bibliotece PKCS11: ' + E.Message, mtError, [mbOK], 0);
    end;
  end;
end;

procedure TForm1.ButtonPKCS11SesCloseClick(Sender: TObject);
begin
  if ComboBoxPKCS11Cert.ItemIndex < 0 then
  begin
    MessageDlg('Wybierz certyfikat', mtInformation, [mbOK], 0);
    Exit;
  end;
  Debug('PKCS11: Zakończ sesję (' + IntToStr(ComboBoxPKCS11Cert.ItemIndex) + '): ' + Certyfikaty[ComboBoxPKCS11Cert.ItemIndex].DisplayName, True);
  try
    if TlgoPKCS11Certificate(Certyfikaty[ComboBoxPKCS11Cert.ItemIndex]).Session.ExtObject = nil then
    begin
      Debug('Sesja nie została rozpoczęta');
      MessageDlg('Sesja nie została rozpoczęta', mtInformation, [mbOK], 0);
      Exit;
    end;
    TlgoPKCS11CertificateSigner(Signer).SessionClose(TlgoPKCS11Certificate(Certyfikaty[ComboBoxPKCS11Cert.ItemIndex]).Session.ExtObject);
    Debug('Sesja zakończona');
  except
    on E: Exception do
    begin
      Debug('Błąd podczas próby zamknięcia sesji: ' + E.Message);
      MessageDlg('Błąd podczas próby zamknięcia sesji: ' + E.Message, mtError, [mbOK], 0);
    end;
  end;
end;

procedure TForm1.ButtonPKCS11SesInfoClick(Sender: TObject);
var
  S: String;
  F: TlgPKCS11SessionFlags;
begin
  if ComboBoxPKCS11Cert.ItemIndex < 0 then
  begin
    MessageDlg('Wybierz certyfikat', mtInformation, [mbOK], 0);
    Exit;
  end;
  Debug('PKCS11: Info o sesji (' + IntToStr(ComboBoxPKCS11Cert.ItemIndex) + '): ' + Certyfikaty[ComboBoxPKCS11Cert.ItemIndex].DisplayName, True);
  if TlgoPKCS11Certificate(Certyfikaty[ComboBoxPKCS11Cert.ItemIndex]).Session.ExtObject = nil then
  begin
    Debug('Sesja nie została rozpoczęta');
    MessageDlg('Sesja nie została rozpoczęta', mtInformation, [mbOK], 0);
    Exit;
  end;
  try
    with TlgoPKCS11Certificate(Certyfikaty[ComboBoxPKCS11Cert.ItemIndex]).Session do
    begin
      WriteStr(S, State);
      Debug('State: ' + S);
      F := Flags;
      Debug('Flags: ' + SetToString(PTypeInfo(TypeInfo(TlgPKCS11SessionFlags)), @F));
    end;
  except
    on E: Exception do
    begin
      Debug('Błąd podczas próby pobrania informacji o sesji: ' + E.Message);
      MessageDlg('Błąd podczas próby pobrania informacji o sesji: ' + E.Message, mtError, [mbOK], 0);
    end;
  end;
end;

procedure TForm1.ButtonPKCS11SesLoginClick(Sender: TObject);
begin
  if ComboBoxPKCS11Cert.ItemIndex < 0 then
  begin
    MessageDlg('Wybierz certyfikat', mtInformation, [mbOK], 0);
    Exit;
  end;
  Debug('PKCS11: Zaloguj (' + IntToStr(ComboBoxPKCS11Cert.ItemIndex) + '): ' + Certyfikaty[ComboBoxPKCS11Cert.ItemIndex].DisplayName, True);
  try
    if TlgoPKCS11Certificate(Certyfikaty[ComboBoxPKCS11Cert.ItemIndex]).Session.ExtObject = nil then
    begin
      Debug('Sesja nie została rozpoczęta');
      MessageDlg('Sesja nie została rozpoczęta', mtInformation, [mbOK], 0);
      Exit;
    end;
    TlgoPKCS11Certificate(Certyfikaty[ComboBoxPKCS11Cert.ItemIndex]).Session.Login(EditPKCS11PIN.Text, TlgPKCS11UserType(ComboBoxPKCS11UserType.ItemIndex));
    Debug('Zalogowano');
  except
    on E: Exception do
    begin
      Debug('Błąd podczas próby zalogowania: ' + E.Message);
      MessageDlg('Błąd podczas próby zalogowania: ' + E.Message, mtError, [mbOK], 0);
    end;
  end;
end;

procedure TForm1.ButtonPKCS11SesLogoutClick(Sender: TObject);
begin
  if ComboBoxPKCS11Cert.ItemIndex < 0 then
  begin
    MessageDlg('Wybierz certyfikat', mtInformation, [mbOK], 0);
    Exit;
  end;
  Debug('PKCS11: Wyloguj (' + IntToStr(ComboBoxPKCS11Cert.ItemIndex) + '): ' + Certyfikaty[ComboBoxPKCS11Cert.ItemIndex].DisplayName, True);
  try
    if TlgoPKCS11Certificate(Certyfikaty[ComboBoxPKCS11Cert.ItemIndex]).Session.ExtObject = nil then
    begin
      Debug('Sesja nie została rozpoczęta');
      MessageDlg('Sesja nie została rozpoczęta', mtInformation, [mbOK], 0);
      Exit;
    end;
    TlgoPKCS11Certificate(Certyfikaty[ComboBoxPKCS11Cert.ItemIndex]).Session.Logout;
    Debug('Wylogowano');
  except
    on E: Exception do
    begin
      Debug('Błąd podczas próby wylogowania: ' + E.Message);
      MessageDlg('Błąd podczas próby wylogowania: ' + E.Message, mtError, [mbOK], 0);
    end;
  end;
end;

procedure TForm1.ButtonPKCS11SesStartClick(Sender: TObject);
begin
  if ComboBoxPKCS11Cert.ItemIndex < 0 then
  begin
    MessageDlg('Wybierz certyfikat', mtInformation, [mbOK], 0);
    Exit;
  end;
  Debug('PKCS11: Rozpocznij sesję dla certyfikatu (' + IntToStr(ComboBoxPKCS11Cert.ItemIndex) + '): ' + Certyfikaty[ComboBoxPKCS11Cert.ItemIndex].DisplayName, True);
  try
    if Assigned(TlgoPKCS11Certificate(Certyfikaty[ComboBoxPKCS11Cert.ItemIndex]).Session.ExtObject) then
    begin
      Debug('Sesja już została rozpoczęta');
      MessageDlg('Sesja już została rozpoczęta', mtInformation, [mbOK], 0);
      Exit;
    end;
    TlgoPKCS11CertificateSigner(Signer).SessionStart(TlgoPKCS11Certificate(Certyfikaty[ComboBoxPKCS11Cert.ItemIndex]));
    Debug('Nowa sesja rozpoczęta');
  except
    on E: Exception do
    begin
      Debug('Błąd podczas próby rozpoczęcia sesji: ' + E.Message);
      MessageDlg('Błąd podczas próby rozpoczęcia sesji: ' + E.Message, mtError, [mbOK], 0);
    end;
  end;
end;

procedure TForm1.ButtonPKCS11SlotsClick(Sender: TObject);
var
  Slots: TlgoPKCS11SlotInfoList = nil;
  Info: TlgoPKCS11SlotInfo;
  I: Integer;
  SFlags: TlgPKCS11SlotFlags;
  TFlags: TlgPKCS11TokenFlags;
begin
  Debug('Lista slotów PKCS11', True);
  try
    try
      Slots := TlgoPKCS11CertificateSigner(Signer).GetSlots(False);
      Debug('Lista slotów: ' + IntToStr(Slots.Count));
      for I := 0 to Slots.Count - 1 do
      begin
        Info := Slots.Items[I];
        Debug('Slot ' + IntToStr(I));
        Debug('  SlotDescription: ' + Info.SlotDescription);
        Debug('  ManufacturerID: ' + Info.ManufacturerID);
        SFlags := Info.Flags;
        Debug('  Flags: ' + SetToString(PTypeInfo(TypeInfo(TlgPKCS11SlotFlags)), @SFlags));
        Debug('  HardwareVersion: ' + Info.HardwareVersionStr);
        Debug('  FirmwareVersion: ' + Info.FirmwareVersionStr);
        Debug('  TokenPresent: ' + BoolToStr(Info.TokenPresent));
        if Info.TokenInfo <> nil then
        begin
          Debug('  TokenInfo:');
          Debug('    TokenLabel:' + Info.TokenInfo.TokenLabel);
          Debug('    ManufacturerID:' + Info.TokenInfo.ManufacturerID);
          Debug('    Model:' + Info.TokenInfo.Model);
          Debug('    SerialNumber:' + Info.TokenInfo.SerialNumber);
          TFlags := Info.TokenInfo.Flags;
          Debug('    Flags:' + SetToString(PTypeInfo(TypeInfo(TlgPKCS11TokenFlags)), @TFlags));
          Debug('    MaxSessionCount:' + IntToStr(Info.TokenInfo.MaxSessionCount));
          Debug('    SessionCount:' + IntToStr(Info.TokenInfo.SessionCount));
          Debug('    MaxRwSessionCount:' + IntToStr(Info.TokenInfo.MaxRwSessionCount));
          Debug('    RwSessionCount:' + IntToStr(Info.TokenInfo.RwSessionCount));
          Debug('    MaxPinLen:' + IntToStr(Info.TokenInfo.MaxPinLen));
          Debug('    MinPinLen:' + IntToStr(Info.TokenInfo.MinPinLen));
          Debug('    TotalPublicMemory:' + IntToStr(Info.TokenInfo.TotalPublicMemory));
          Debug('    FreePublicMemory:' + IntToStr(Info.TokenInfo.FreePublicMemory));
          Debug('    TotalPrivateMemory:' + IntToStr(Info.TokenInfo.TotalPrivateMemory));
          Debug('    FreePrivateMemory:' + IntToStr(Info.TokenInfo.FreePrivateMemory));
          Debug('    HardwareVersion:' + Info.TokenInfo.HardwareVersionStr);
          Debug('    FirmwareVersion:' + Info.TokenInfo.FirmwareVersionStr);
          Debug('    UtcTime:' + Info.TokenInfo.UtcTime);
        end;
      end;
    except
      on E: Exception do
      begin
        Debug('Błąd podczas próby pobrania listy slotów: ' + E.Message);
        MessageDlg('Błąd podczas próby pobrania listy slotów: ' + E.Message, mtError, [mbOK], 0);
      end;
    end;
  finally
    if Assigned(Slots) then
      Slots.Free;
  end;
end;

procedure TForm1.ButtonEdekPodpiszCertClick(Sender: TObject);
var
  Wej: String;
  Wyj: UTF8String;
begin
  Debug('Podpis eDeklaracji certyfikatem', True);
  if (Certyfikaty.Count = 0) or (ComboBoxEdekCert.ItemIndex < 0) then
  begin
    Debug('BŁĄD: Brak wybranego certyfikatu.');
    MessageDlg('Brak wybranego certyfikatu.', mtError, [mbOK], 0);
    Exit;
  end;

  try
    Debug('Plik wej: ' + FileNameEditEDPCWej.FileName);
    Wej := QuickLoad(FileNameEditEDPCWej.FileName);

    DebugCert(Certyfikaty[ComboBoxEdekCert.ItemIndex]);
    Debug('Podpisywanie');
    EDek.PodpiszCertyfikatem(Wej, Certyfikaty[ComboBoxEdekCert.ItemIndex], Wyj);

    Debug('Plik wyj: ' + FileNameEditEDPCWyj.FileName);
    QuickSave(FileNameEditEDPCWyj.FileName, Wyj);

    Debug('Podpisano');
  except
    on E: EAbort do
    begin
      Debug('Anulowano');
      MessageDlg('Anulowano', mtInformation, [mbOK], 0);
    end;
    on E: Exception do
    begin
      Debug('Błąd podzas podpisywaania (%s): %s', [E.ClassName, E.Message]);
      MessageDlg(Format('Błąd podzas podpisywaania (%s): %s', [E.ClassName, E.Message]), mtError, [mbOK], 0);
    end;
  end;
end;

procedure TForm1.ButtonEdekPodpiszAutClick(Sender: TObject);
var
  Wej: String;
  Wyj: UTF8String;
begin
  Debug('Podpis eDeklaracji certyfikatem', True);
  try
    Debug('Plik wej: ' + FileNameEditEDPAWej.FileName);
    Wej := QuickLoad(FileNameEditEDPAWej.FileName);

    DebugAuth(EditEDPImie.Text, EditEDPNazwisko.Text, EditEDPNIP.Text,
      DateTimePickerEDPDataU.Date, FloatSpinEditEDPKwota.Value);
    Debug('Podpisywanie');

    EDek.PodpiszDanymiAut(Wej, EditEDPImie.Text, EditEDPNazwisko.Text,
      EditEDPNIP.Text, DateTimePickerEDPDataU.Date, FloatSpinEditEDPKwota.Value,
      Wyj);

    Debug('Plik wyj: ' + FileNameEditEDPAWyj.FileName);
    QuickSave(FileNameEditEDPAWyj.FileName, Wyj);

    Debug('Podpisano');
  except
    on E: Exception do
    begin
      Debug('Błąd podzas podpisywaania (%s): %s', [E.ClassName, E.Message]);
      MessageDlg(Format('Błąd podzas podpisywaania (%s): %s', [E.ClassName, E.Message]), mtError, [mbOK], 0);
    end;
  end;
end;

procedure TForm1.ButtonEDBWyslijClick(Sender: TObject);
var
  Dane: String;
  NrRef, Opis: UTF8String;
  Status: Integer;
  S: String;
begin
  Debug('Wyślij eDeklarację', True);
  if ComboBoxEDBRodzBram.ItemIndex < 0 then
  begin
    MessageDlg('Proszę wybrać rodzaj bramki.', mtInformation, [mbOK], 0);
    Exit;
  end;
  if ComboBoxEDBRodzPodp.ItemIndex < 0 then
  begin
    MessageDlg('Proszę wybrać rodzaj podpisu, jakim podpisano deklarację', mtInformation, [mbOK], 0);
    Exit;
  end;

  try
    Debug('Plik wej: ' + FileNameEditEDBPlikWej.FileName);
    Dane := QuickLoad(FileNameEditEDBPlikWej.FileName);

    Str(TlgoEDekGateType(ComboBoxEDBRodzBram.ItemIndex), S);
    Debug('Bramka: ' + S);
    Str(TlgoEDekSignType(ComboBoxEDBRodzPodp.ItemIndex), S);
    Debug('Podpis: ' + S);

    Debug('Wysyłanie');

    EDek.Wyslij(Dane, TlgoEDekGateType(ComboBoxEDBRodzBram.ItemIndex),
      TlgoEDekSignType(ComboBoxEDBRodzPodp.ItemIndex), NrRef, Status, Opis);

    Debug('Status: ' + IntToStr(Status));
    Debug('Opis: ' + Opis);
    Debug('Nr ref.: ' + NrRef);

    if (Status >= 100) and (Status <= 399) then
    begin
      EditEDBNrRef.Text := NrRef;
      Debug('Wysłano');
    end
    else
      Debug('NIE wysłano');
  except
    on E: Exception do
    begin
      Debug('Błąd podczas wysyłania eDeklaracji (%s): %s', [E.ClassName, E.Message]);
      MessageDlg(Format('Błąd podczas wysyłania eDeklaracji (%s): %s', [E.ClassName, E.Message]), mtError, [mbOK], 0);
    end;
  end;
end;

procedure TForm1.ButtonEDBUPOClick(Sender: TObject);
var
  Status: Integer;
  S: String;
  Opis, UPO: UTF8String;
begin
  Debug('Sprawdź status eDeklaracji / pobierz UPO', True);
  if EditEDBNrRef.Text = '' then
  begin
    MessageDlg('Wprowadź nr referencyjny', mtInformation, [mbOK], 0);
    Exit;
  end;
  if ComboBoxEDBRodzBramUPO.ItemIndex < 0 then
  begin
    MessageDlg('Wybierz rodzaj bramki', mtInformation, [mbOK], 0);
    Exit;
  end;

  try
    Debug('Nr ref: ' + EditEDBNrRef.Text);
    Str(TlgoEDekGateType(ComboBoxEDBRodzBramUPO.ItemIndex), S);
    Debug('Bramka: ' + S);
    Debug('Sprawdzanie statusu');

    EDek.PobierzUPO(EditEDBNrRef.Text, TlgoEDekGateType(ComboBoxEDBRodzBramUPO.ItemIndex), Status, Opis, UPO);

    Debug('Status: ' + IntToStr(Status));
    Debug('Opis: ' + Opis);

    if Status = 200 then
    begin
      Debug('Pobrano UPO');
      Debug('UPO zapisano do: ' + FileNameEditEDBPlikWyj.FileName);
      QuickSave(FileNameEditEDBPlikWyj.FileName, UPO);
    end
    else
      Debug('NIE pobrano UPO');
  except
    on E: Exception do
    begin
      Debug('Błąd podczas sprawdzania statusu eDeklaracji (%s): %s', [E.ClassName, E.Message]);
      MessageDlg(Format('Błąd podczas sprawdzania statusu eDeklaracji (%s): %s', [E.ClassName, E.Message]), mtError, [mbOK], 0);
    end;
  end;
end;

procedure TForm1.ButtonCertReloadClick(Sender: TObject);
begin
  LoadCertList;
end;

procedure TForm1.ButtonObjCountClick(Sender: TObject);
begin
  Debug('Ilość obiektów: ' + IntToStr(lgpDbgObjectCount), True);
end;

procedure TForm1.ButtonCertLoadFromFileClick(Sender: TObject);
var
  CertFileName, PrivKeyFileName, Password: String;
  CertFormat, KeyFormat: TlgoEncodingType;
  CertStream: TFileStream = nil;
  PrivKeyStream: TFileStream = nil;
  Cert: TlgoCertificate;
begin
  CertFormat := letPEM;
  KeyFormat := letPEM;
  CertFileName := '';
  PrivKeyFileName := '';
  Password := '';
  if TForm4.Execute(CertFileName, PrivKeyFileName, Password, CertFormat, KeyFormat) then
  begin
    try
      CertStream := TFileStream.Create(CertFileName, fmOpenRead);
      if PrivKeyFileName <> '' then
        PrivKeyStream := TFileStream.Create(PrivKeyFileName, fmOpenRead);
      Cert := Signer.LoadFromStream(CertStream, CertFormat, PrivKeyStream, KeyFormat, Password);
      if not Assigned(Certyfikaty) then
        Certyfikaty := TlgoCertificates.Create(True);
      Certyfikaty.Add(Cert);
      UpdateCertList;
    finally
      if CertStream <> nil then
        CertStream.Free;
      if PrivKeyStream <> nil then
        PrivKeyStream.Free;
    end;
  end;
end;

end.

