unit Unit1;

interface

uses
  Classes, SysUtils, Forms, Controls, Graphics, Dialogs, ComCtrls, StdCtrls,
  ExtCtrls, Spin, LibGovPl4Intf, LibGovPl4Obj, LibGovPl4Backend, LibGovPl4XAdES,
  LibGovPl4EDek, LibGovPl4JPK, Types, Mask, TypInfo, Buttons, LibGovPl4XML,
  Windows, ShellApi;

type

  { TForm1 }

  TForm1 = class(TForm)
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
    ButtonShowCert: TButton;
    ButtonSetup: TButton;
    CheckBoxJPKBCert: TCheckBox;
    CheckBoxJPKPCAdHoc: TCheckBox;
    CheckBoxJPKPAAdHoc: TCheckBox;
    ComboBoxEDBRodzBram: TComboBox;
    ComboBoxJPKBRodzBramUPO: TComboBox;
    ComboBoxJPKPCRodzBram: TComboBox;
    ComboBoxEDBRodzBramUPO: TComboBox;
    ComboBoxEDBRodzPodp: TComboBox;
    ComboBoxJPKCert: TComboBox;
    ComboBoxJPKPARodzBram: TComboBox;
    ComboBoxJPKBRodzBram: TComboBox;
    ComboBoxEdekCert: TComboBox;
    DateTimePickerEDPDataU: TDateTimePicker;
    DateTimePickerJPKPDataU: TDateTimePicker;
    EditEDBNrRef: TEdit;
    EditJPKBNrRef: TEdit;
    EditJPKPImie: TEdit;
    EditEDPNazwisko: TEdit;
    EditJPKPNazwisko: TEdit;
    EditEDPNIP: TEdit;
    EditEDPImie: TEdit;
    EditJPKPNIP: TEdit;
    FileNameEditJPKBPlikWyj: TEdit;
    FileNameEditJPKBIU: TEdit;
    FileNameEditJPKBEnc: TEdit;
    FileNameEditJPKPAEnc: TEdit;
    FileNameEditJPKPCInitUpload: TEdit;
    FileNameEditJPKPAInitUpload: TEdit;
    FileNameEditJPKPCWej: TEdit;
    FileNameEditJPKPCEnc: TEdit;
    FileNameEditJPKPAWej: TEdit;
    FileNameEditEDBPlikWej: TEdit;
    FileNameEditEDBPlikWyj: TEdit;
    FileNameEditEDPCWej: TEdit;
    FileNameEditEDPAWej: TEdit;
    FileNameEditEDPCWyj: TEdit;
    FileNameEditEDPAWyj: TEdit;
    FloatSpinEditEDPKwota: TEdit;
    FloatSpinEditJPKPKwota: TEdit;
    GroupBox1: TGroupBox;
    GroupBox2: TGroupBox;
    GroupBox3: TGroupBox;
    GroupBox4: TGroupBox;
    Label16: TLabel;
    Label14: TLabel;
    Label15: TLabel;
    Label17: TLabel;
    Label18: TLabel;
    Label19: TLabel;
    Label20: TLabel;
    Label21: TLabel;
    Label22: TLabel;
    Label23: TLabel;
    Label27: TLabel;
    Label28: TLabel;
    Label29: TLabel;
    Label30: TLabel;
    Label31: TLabel;
    Label32: TLabel;
    Label35: TLabel;
    Label36: TLabel;
    Label37: TLabel;
    Label38: TLabel;
    Label39: TLabel;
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
    Label50: TLabel;
    Label51: TLabel;
    Label52: TLabel;
    Label53: TLabel;
    Label54: TLabel;
    ListViewCert: TListView;
    PageControl1: TPageControl;
    Panel1: TScrollBox;
    Panel2: TPanel;
    Panel3: TPanel;
    Splitter1: TSplitter;
    TabSheetJPKBramka: TTabSheet;
    TabSheetJPKPodpisAut: TTabSheet;
    TabSheetJPKPodpisCert: TTabSheet;
    TabSheetEDekBramka: TTabSheet;
    TabSheetEDekPodpisAut: TTabSheet;
    TabSheetEDekPodpisCert: TTabSheet;
    TabSheetCert: TTabSheet;
    TabSheetSetup: TTabSheet;
    OpenDialog1: TOpenDialog;
    SaveDialog1: TSaveDialog;
    SpeedButton1: TSpeedButton;
    SpeedButton2: TSpeedButton;
    SpeedButton3: TSpeedButton;
    SpeedButton4: TSpeedButton;
    SpeedButton5: TSpeedButton;
    SpeedButton6: TSpeedButton;
    SpeedButton7: TSpeedButton;
    SpeedButton8: TSpeedButton;
    SpeedButton9: TSpeedButton;
    SpeedButton10: TSpeedButton;
    SpeedButton11: TSpeedButton;
    SpeedButton12: TSpeedButton;
    SpeedButton13: TSpeedButton;
    SpeedButton14: TSpeedButton;
    SpeedButton15: TSpeedButton;
    Panel5: TPanel;
    Panel6: TPanel;
    Splitter2: TSplitter;
    MemoLog: TMemo;
    ListViewObj: TListView;
    ButtonObjShow: TButton;
    ButtonObjClea: TButton;
    ButtonObjCount: TButton;
    TabSheetPKCS11: TTabSheet;
    GroupBox23: TGroupBox;
    ButtonPKCS11Info: TButton;
    ButtonPKCS11Slots: TButton;
    GroupBox24: TGroupBox;
    Label124: TLabel;
    ComboBoxPKCS11Cert: TComboBox;
    Label125: TLabel;
    EditPKCS11PIN: TEdit;
    ButtonPKCS11SesStart: TButton;
    ButtonPKCS11SesLogin: TButton;
    ButtonPKCS11SesLogout: TButton;
    ButtonPKCS11SesClose: TButton;
    ButtonPKCS11SesInfo: TButton;
    Label126: TLabel;
    ComboBoxPKCS11UserType: TComboBox;
    TabSheetXMLVer: TTabSheet;
    RadioGroupXMLVal: TRadioGroup;
    GroupBoxLibXML2Par: TGroupBox;
    CheckBoxLibXML2Cache: TCheckBox;
    Label132: TLabel;
    DirectoryEditLibXML2Cache: TEdit;
    GroupBox25: TGroupBox;
    FileNameEditXMLVer: TEdit;
    Label127: TLabel;
    ButtonXMLVer: TButton;
    ButtonXMLVerAdd: TButton;
    GroupBox26: TGroupBox;
    Label128: TLabel;
    FileNameEditXMLTransSrc: TEdit;
    Label129: TLabel;
    FileNameEditXMLTransDst: TEdit;
    ButtonXMLTrans: TButton;
    CheckBoxXMLTransOpen: TCheckBox;
    ButtonXMLTransAdd: TButton;
    SpeedButton29: TSpeedButton;
    SpeedButton30: TSpeedButton;
    SpeedButton31: TSpeedButton;
    SpeedButton32: TSpeedButton;
    Panel7: TPanel;
    Label6: TLabel;
    Label10: TLabel;
    Label1: TLabel;
    Label2: TLabel;
    Label11: TLabel;
    Label3: TLabel;
    Label4: TLabel;
    Label5: TLabel;
    Label7: TLabel;
    Label8: TLabel;
    Label9: TLabel;
    Label12: TLabel;
    Label13: TLabel;
    Label24: TLabel;
    Label25: TLabel;
    Label26: TLabel;
    Label33: TLabel;
    Label34: TLabel;
    Label115: TLabel;
    SBFileNameEditJPKRSAProd: TSpeedButton;
    SBFileNameEditJPKRSATest: TSpeedButton;
    SBFilenameEditLibXML2: TSpeedButton;
    Label120: TLabel;
    SpeedButton28: TSpeedButton;
    ComboBoxHTTPCli: TComboBox;
    ComboBoxRandGen: TComboBox;
    ComboBoxBase64: TComboBox;
    ComboBoxMD5: TComboBox;
    ComboBoxSHA1: TComboBox;
    ComboBoxSHA256: TComboBox;
    ComboBoxSign: TComboBox;
    ComboBoxEDek: TComboBox;
    ComboBoxXMLC14N: TComboBox;
    ComboBoxXMLRead: TComboBox;
    ComboBoxZip: TComboBox;
    ComboBoxAES256: TComboBox;
    ComboBoxRSAEnc: TComboBox;
    ComboBoxXAdESSHA: TComboBox;
    CheckBoxXAdESCzas: TCheckBox;
    CheckBoxEDekC14N: TCheckBox;
    FileNameEditJPKRSAProd: TEdit;
    FileNameEditJPKRSATest: TEdit;
    FilenameEditLibXML2: TEdit;
    FileNameEditLibPKCS11: TEdit;
    Label121: TLabel;
    FileNameEditLibXlst: TEdit;
    SpeedButton33: TSpeedButton;
    Label122: TLabel;
    FileNameEditLibExslt: TEdit;
    SpeedButton34: TSpeedButton;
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
    procedure ButtonShowCertClick(Sender: TObject);
    procedure ButtonSetupClick(Sender: TObject);
    procedure FormCreate(Sender: TObject);
    procedure FormDestroy(Sender: TObject);
    procedure SBFileNameEditJPKRSAProdClick(Sender: TObject);
    procedure ButtonObjShowClick(Sender: TObject);
    procedure ButtonObjCleaClick(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure ButtonObjCountClick(Sender: TObject);
    procedure ButtonPKCS11InfoClick(Sender: TObject);
    procedure ButtonPKCS11SlotsClick(Sender: TObject);
    procedure ButtonPKCS11SesStartClick(Sender: TObject);
    procedure ButtonPKCS11SesLoginClick(Sender: TObject);
    procedure ButtonPKCS11SesLogoutClick(Sender: TObject);
    procedure ButtonPKCS11SesCloseClick(Sender: TObject);
    procedure ButtonPKCS11SesInfoClick(Sender: TObject);
    procedure ButtonXMLVerAddClick(Sender: TObject);
    procedure ButtonXMLVerClick(Sender: TObject);
    procedure ButtonXMLTransAddClick(Sender: TObject);
    procedure ButtonXMLTransClick(Sender: TObject);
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

    procedure Debug(ATekst: String; ALinia: Boolean = False); overload;
    procedure Debug(ATekst: String; ADane: array of const); overload;
    procedure DebugCert(ACertyfikat: TlgoCertificate);
    procedure DebugAuth(AImie, ANazwisko, ANIP: String; ADataU: TDate; AKwota: Currency);
    //procedure DebugJPKItem(const AJPKItem: TlgJPKItem);

    //procedure DebugKSeFResponse(AResp: TKSeFResponse);

    procedure LoadCertList;
  end;

var
  Form1: TForm1;

implementation

{$R *.dfm}

uses
  DateUtils, Unit2, Unit3;

const
  RDRCLS: array[0..1] of UTF8String = ('TlgMSXMLReader', 'TlgLibXML2Reader');

procedure QuickSave(const APlik, ADane: String); overload;
var
  FS: TFileStream;
begin
  FS := nil;
  try
    FS := TFileStream.Create(APlik, fmCreate);
    FS.Write(ADane[1], Length(ADane));
  finally
    FS.Free;
  end;
end;

procedure QuickSave(const APlik: String; const ADane: TByteDynArray); overload;
var
  FS: TFileStream;
begin
  FS := nil;
  try
    FS := TFileStream.Create(APlik, fmCreate);
    FS.Write(ADane[0], Length(ADane));
  finally
    FS.Free;
  end;
end;

function QuickLoad(const APlik: String): String;
var
  FS: TFileStream;
begin
  FS := nil;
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
    MessageDlg('Nie mo¿na za³adowaæ biblioteki ' + LGP_LIBNAME,
      mtError, [mbOK], 0);
    ButtonSetup.Enabled := False;
    Exit;
  end;
  {$IFEND}
  lgplInit;
  Debug('lgplVersion: ' + IntToHex(lgplVersion, 8));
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
  {$IF DECLARED(LIBGOVPL_DYNAMIC)}
  if LibGovPl4Handle <> 0 then
  {$IFEND}
  lgplExit;
end;

procedure TForm1.SBFileNameEditJPKRSAProdClick(Sender: TObject);
const
  FLT_PEM = 'Pliki PEM (*.pem)|*.pem|Wszystkie pliki (*.*)|*.*';
  FLT_DLL = 'Pliki DLL (*.dll)|*.dll|Wszystkie pliki (*.*)|*.*';
  FLT_XML = 'Pliki XML (*.xml)|*.xml|Wszystkie pliki (*.*)|*.*';
  FLT_SIG = 'Pliki SIG (*.sig)|*.sig|Wszystkie pliki (*.*)|*.*';
  FLT_ENC = 'Pliki ENC (*.enc)|*.enc|Wszystkie pliki (*.*)|*.*';
  FLT_ZIP = 'Pliki ZIP (*.zip)|*.zip|Wszystkie pliki (*.*)|*.*';
  FLT_HTM = 'Pliki HTML (*.html)|*.html|Wszystkie pliki (*.*)|*.*';
var
  E: TEdit;
  D: TOpenDialog;
begin
  D := nil;
  E := nil;
  case TComponent(Sender).Tag of
    1: begin
      E := FileNameEditJPKRSAProd;
      OpenDialog1.Filter := FLT_PEM;
      D := OpenDialog1;
    end;
    2: begin
      E := FileNameEditJPKRSATest;
      OpenDialog1.Filter := FLT_PEM;
      D := OpenDialog1;
    end;
    6: begin
      E := FilenameEditLibXML2;
      OpenDialog1.Filter := FLT_DLL;
      D := OpenDialog1;
    end;
    7: begin
      E := FileNameEditEDBPlikWej;
      OpenDialog1.Filter := FLT_SIG;
      D := OpenDialog1;
    end;
    8: begin
      E := FileNameEditEDBPlikWyj;
      OpenDialog1.Filter := FLT_XML;
      D := OpenDialog1;
    end;
    9: begin
      E := FileNameEditEDPCWej;
      OpenDialog1.Filter := FLT_XML;
      D := OpenDialog1;
    end;
    10: begin
      E := FileNameEditEDPCWyj;
      D := SaveDialog1;
      D.Filter := FLT_SIG;
    end;
    11: begin
      E := FileNameEditEDPAWej;
      D := OpenDialog1;
      D.Filter := FLT_XML;
    end;
    12: begin
      E := FileNameEditEDPAWyj;
      D := SaveDialog1;
      D.Filter := FLT_SIG;
    end;
    13: begin
      E := FileNameEditJPKPCWej;
      D := OpenDialog1;
      D.Filter := FLT_XML;
    end;
    14: begin
      E := FileNameEditJPKPCEnc;
      D := SaveDialog1;
      D.Filter := FLT_ENC;
    end;
    15: begin
      E := FileNameEditJPKPCInitUpload;
      D := SaveDialog1;
      D.Filter := FLT_SIG;
    end;
    16: begin
      E := FileNameEditJPKPAWej;
      D := OpenDialog1;
      D.Filter := FLT_XML;
    end;
    17: begin
      E := FileNameEditJPKPAEnc;
      D := SaveDialog1;
      D.Filter := FLT_ENC;
    end;
    18: begin
      E := FileNameEditJPKPAInitUpload;
      D := SaveDialog1;
      D.Filter := FLT_SIG;
    end;
    19: begin
      E := FileNameEditJPKBIU;
      D := OpenDialog1;
      D.Filter := FLT_SIG;
    end;
    20: begin
      E := FileNameEditJPKBEnc;
      D := OpenDialog1;
      D.Filter := FLT_ENC;
    end;
    21: begin
      E := FileNameEditJPKBPlikWyj;
      D := SaveDialog1;
      D.Filter := FLT_XML;
    end;
    34: begin
      E := FileNameEditLibPKCS11;
      D := OpenDialog1;
      D.Filter := FLT_DLL;
    end;
    35: ; // Wybor katalogu.
    36: begin
      E := FileNameEditXMLVer;
      D := OpenDialog1;
      D.Filter := FLT_XML;
    end;
    37: begin
      E := FileNameEditXMLTransSrc;
      D := OpenDialog1;
      D.Filter := FLT_XML;
    end;
    38: begin
      E := FileNameEditXMLTransDst;
      D := SaveDialog1;
      D.Filter := FLT_HTM;
    end;
    39: begin
      E := FileNameEditLibXlst;
      OpenDialog1.Filter := FLT_DLL;
      D := OpenDialog1;
    end;
    40: begin
      E := FileNameEditLibExslt;
      OpenDialog1.Filter := FLT_DLL;
      D := OpenDialog1;
    end;
  end;
  if D = nil then
    Exit;
  D.FileName := E.Text;
  if D.Execute then
  begin
    E.Text := D.FileName;
    case TComponent(Sender).Tag of
      9: begin
        FileNameEditEDPCWyj.Text := D.FileName + '.sig';
      end;
      11: begin
        FileNameEditEDPAWyj.Text := D.FileName + '.sig';
      end;
      13: begin
        FileNameEditJPKPCEnc.Text := D.FileName + '.enc';
        FileNameEditJPKPCInitUpload.Text := D.FileName + '.iu.sig';
      end;
      16: begin
        FileNameEditJPKPAEnc.Text := D.FileName + '.enc';
        FileNameEditJPKPAInitUpload.Text := D.FileName + '.iu.sig';
      end;
      37: begin
        FileNameEditXMLTransDst.Text := D.FileName + '.html';
      end;
    end;
  end;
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
  TlgoLibXML2Backend.SetCacheExternals(CheckBoxLibXML2Cache.Checked);
  TlgoLibXML2Backend.SetCacheDir(DirectoryEditLibXML2Cache.Text);
  if not DirectoryExists(DirectoryEditLibXML2Cache.Text) then
    CreateDir(DirectoryEditLibXML2Cache.Text);
  TlgoLibXML2Backend.SetHTTPClient(HTTPClient);
end;

procedure TForm1.Debug(ATekst: String; ALinia: Boolean);
begin
  if ALinia then
    MemoLog.Lines.Append('-------------------------------');
  MemoLog.Lines.Append(ATekst);
end;

procedure TForm1.Debug(ATekst: String; ADane: array of const);
begin
  MemoLog.Lines.Append(Format(ATekst, ADane));
end;

procedure TForm1.DebugCert(ACertyfikat: TlgoCertificate);
begin
  MemoLog.Lines.Append('Certyfikat (' + ACertyfikat.ObjClassName + ')');
  MemoLog.Lines.Append('  Nr seryjny: ' + ACertyfikat.SerialNoDec + ' (' + ACertyfikat.SerialNoHex + ')');
  MemoLog.Lines.Append('  Nazwa: ' + Utf8ToAnsi(ACertyfikat.DisplayName));
  MemoLog.Lines.Append('  Wa¿ny od ' + DateTimeToStr(ACertyfikat.ValidFrom) + ' do ' + DateTimeToStr(ACertyfikat.ValidTo));
  MemoLog.Lines.Append('  Podmiot: ' + Utf8ToAnsi(ACertyfikat.Subject));
  MemoLog.Lines.Append('  Wydawca: ' + Utf8ToAnsi(ACertyfikat.Issuer));
  //MemoLog.Append('  Rodzaj podpisu: ' + ACertyfikat.Signature);
end;

procedure TForm1.DebugAuth(AImie, ANazwisko, ANIP: String; ADataU: TDate;
  AKwota: Currency);
begin
  MemoLog.Lines.Append('Dane autoryzuj¹ce:');
  MemoLog.Lines.Append('  NIP: ' + ANIP);
  MemoLog.Lines.Append('  Imiê: ' + AImie);
  MemoLog.Lines.Append('  Nazwisko: ' + ANazwisko);
  MemoLog.Lines.Append('  Data urodzenia: ' + DateToStr(ADataU));
  MemoLog.Lines.Append('  Kwota: ' + CurrToStr(AKwota));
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
var
  I: Integer;
  LI: TListItem;
  S: String;
begin
  Debug('Pobieranie listy certyfikatów', True);

  if Assigned(Certyfikaty) then
    Certyfikaty.Free;

  ListViewCert.Items.Clear;
  ComboBoxEdekCert.Items.Clear;
  ComboBoxJPKCert.Items.Clear;
  ComboBoxPKCS11Cert.Items.Clear;

  Certyfikaty := Signer.List;
  for I := 0 to Certyfikaty.Count - 1 do
  begin
    Debug('Certyfikat nr ' + IntToStr(I));
    DebugCert(Certyfikaty[I]);
    with Certyfikaty[I] do
    begin
      LI := ListViewCert.Items.Add;
      LI.Caption := IntToStr(I);
      LI.SubItems.Add(Utf8ToAnsi(DisplayName));
      LI.SubItems.Add(DateToStr(ValidFrom));
      LI.SubItems.Add(DateToStr(ValidTo));
      LI.SubItems.Add(SerialNoDec);
      LI.SubItems.Add(Utf8ToAnsi(Issuer));
      LI.SubItems.Add(Utf8ToAnsi(Subject));

      S := Utf8ToAnsi(DisplayName) + ' (' + DateToStr(ValidFrom) + ' - ' + DateToStr(ValidTo) + ')';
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
  FS: TFileStream;
begin
  FS := nil;
  if SameText(ComboBoxSign.Text, PKCS11LIBCLASS) and (FileNameEditLibPKCS11.Text = '') then
  begin
    MessageDlg('WprowadŸ nazwê pliku biblioteki PKCS#11', mtInformation, [mbOK], 0);
    Exit;
  end;
  if not Assigned(Signer) and (ComboBoxSign.ItemIndex >= 0) then
  begin
    Signer := lgoCreateSigner(ComboBoxSign.Text);
    if SameText(Signer.ObjClassName, PKCS11LIBCLASS) then
    begin
      try
        TlgoPKCS11CertificateSigner(Signer).LoadLibrary(FileNameEditLibPKCS11.Text);
      except
        on E: Exception do
        begin
          MessageDlg('Wyst¹pi³ b³¹d podczas próby za³adowania biblioteki PKCS#11', mtError, [mbOK], 0);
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
        lgoCheckResult(lgpWST_RegisterTransport);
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
    if ComboBoxRandGen.ItemIndex >= 0 then
      RandomGeneratorClass := ComboBoxRandGen.Text;
    if ComboBoxXMLRead.ItemIndex >= 0 then
      XMLReaderClass := ComboBoxXMLRead.Text;
    try
      FS := TFileStream.Create(FileNameEditJPKRSAProd.Text, fmOpenRead);
      JPKRSAProd := TlgoRSAPublicKey.CreateKey(ComboBoxRSAEnc.Text, FS);
    finally
      if Assigned(FS) then
        FreeAndNil(FS);
    end;
    try
      FS := TFileStream.Create(FileNameEditJPKRSATest.Text, fmOpenRead);
      JPKRSATest := TlgoRSAPublicKey.CreateKey(ComboBoxRSAEnc.Text, FS);
    finally
      if Assigned(FS) then
        FreeAndNil(FS);
    end;
    RSAKeyProd := JPKRSAProd;
    RSAKeyTest := JPKRSATest;
  end;

  if FileNameEditLibXML2.Text <> '' then
    if not TlgoLibXML2Backend.LoadLibXML(FileNameEditLibXML2.Text) then
      MessageDlg('Nie mo¿na z³adowaæ biblioteki: ' + FileNameEditLibXML2.Text,
        mtError, [mbOK], 0);
  if (FileNameEditLibXlst.Text <> '') or (FileNameEditLibExslt.Text <> '')  then
    if not TlgoLibXML2Backend.LoadLibXSLT(FileNameEditLibXlst.Text, FileNameEditLibExslt.Text) then
      MessageDlg('Nie mo¿na za³adowaæ biblioteki libxslt lub libexslt.', mtError, [mbOK], 0);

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
  Debug('RandomGeneratorClass: ' + JPK.RandomGeneratorClass);
  Debug('XMLReaderClass: ' + JPK.XMLReaderClass);
  if Signer is TlgoPKCS11CertificateSigner then
    ButtonPKCS11InfoClick(nil);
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
  Debug('JPK - SprawdŸ status / pobierz UPO', True);
  try
    Status := JPK.RequestUPO(EditJPKBNrRef.Text, TlgoEDekGateType(ComboBoxJPKBRodzBramUPO.ItemIndex),
      Opis, Szczegoly, UPO, Timestamp);
    Debug('Status: ' + IntToStr(Status));
    Debug('Opis: ' + Utf8ToAnsi(Opis));
    Debug('Szczegó³y: ' + Utf8ToAnsi(Szczegoly));
    Debug('Timestamp: ' + Timestamp);
    if Status = 200 then
    begin
      QuickSave(FileNameEditJPKBPlikWyj.Text, UPO);
      Debug('Pobrano UPO');
    end
    else
      Debug('Nie pobrano UPO');
  except
    on E: Exception do
    begin
      Debug('B³¹d podzas sprawdzania statusu JPK (%s): %s', [E.ClassName, E.Message]);
      MessageDlg(Format('B³¹d podzas sprawdzania statusu JPK (%s): %s', [E.ClassName, Utf8ToAnsi(E.Message)]), mtError, [mbOK], 0);
    end;
  end;
end;

procedure TForm1.ButtonJPKBWyslijClick(Sender: TObject);
var
  InitUpload: UTF8String;
  EncStream: TFileStream;
  RefNo: UTF8String;
begin
  EncStream := nil;
  Debug('Wyœlij JPK', True);
  try
    try
      Debug('Wczytywanie struktury InitUpload: ' + FileNameEditJPKBIU.Text);
      InitUpload := QuickLoad(FileNameEditJPKBIU.Text);

      Debug('Otwarcie strumienia z zaszyfrowanymi danymi: ' + FileNameEditJPKBEnc.Text);
      EncStream := TFileStream.Create(FileNameEditJPKBEnc.Text, fmOpenRead);

      Debug('Wysy³anie');
      JPK.Send(InitUpload, EncStream, RefNo, TlgoEDekGateType(ComboBoxJPKBRodzBram.ItemIndex),
        CheckBoxJPKBCert.Checked);

      EditJPKBNrRef.Text := RefNo;
      Debug('Wys³ano plik JPK, ref no: ' + RefNo);
    except
      on E: Exception do
      begin
        Debug('B³¹d podzas wysy³ania JPK (%s): %s', [E.ClassName, E.Message]);
        MessageDlg(Format('B³¹d podzas wysy³ania JPK (%s): %s', [E.ClassName, E.Message]), mtError, [mbOK], 0);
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
  Debug('Podpis JPK danymi autoryzuj¹cymi', True);
  try
    try
      Debug('Plik wejœciowy: ' + FileNameEditJPKPAWej.Text);
      IStream := TFileStream.Create(FileNameEditJPKPAWej.Text, fmOpenRead);

      Debug('Plik wynikowy (enc. zip): ' + FileNameEditJPKPAEnc.Text );
      OStream := TFileStream.Create(FileNameEditJPKPAEnc.Text, fmCreate);

      Debug('Na ¿¹danie (ad hoc): ' + BoolToStr(CheckBoxJPKPCAdHoc.Checked));

      S := GetEnumName(TypeInfo(TlgoEDekGateType), ComboBoxJPKPARodzBram.ItemIndex);
      //WriteStr(S, TlgoEDekGateType(ComboBoxJPKPARodzBram.ItemIndex));
      Debug('Bramka (klucz rsa): ' + S);

      DebugAuth(EditJPKPImie.Text, EditJPKPNazwisko.Text, EditJPKPNIP.Text,
        DateTimePickerJPKPDataU.Date, StrToCurr(FloatSpinEditJPKPKwota.Text));

      JPK.SignAuthData(AnsiToUtf8(EditJPKPNIP.Text), AnsiToUtf8(EditJPKPImie.Text), AnsiToUtf8(EditJPKPNazwisko.Text),
        DateTimePickerJPKPDataU.Date, StrToCurr(FloatSpinEditJPKPKwota.Text),
        TlgoEDekGateType(ComboBoxJPKPARodzBram.ItemIndex), CheckBoxJPKPCAdHoc.Checked,
        IStream, OStream, InitUp);

      Debug('Podpisano');

      Debug('Zapis InitUpload do pliku: ' + FileNameEditJPKPCInitUpload.Text);
      QuickSave(FileNameEditJPKPCInitUpload.Text, InitUp);
    except
      on E: Exception do
      begin
        Debug('B³¹d podzas podpisywaania (%s): %s', [E.ClassName, E.Message]);
        MessageDlg(Format('B³¹d podzas podpisywaania (%s): %s', [E.ClassName, E.Message]), mtError, [mbOK], 0);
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
      Debug('Plik wejœciowy: ' + FileNameEditJPKPCWej.Text);
      IStream := TFileStream.Create(FileNameEditJPKPCWej.Text, fmOpenRead);

      Debug('Plik wynikowy (enc. zip): ' + FileNameEditJPKPCEnc.Text );
      OStream := TFileStream.Create(FileNameEditJPKPCEnc.Text, fmCreate);

      Debug('Na ¿¹danie (ad hoc): ' + BoolToStr(CheckBoxJPKPCAdHoc.Checked));

      S := GetEnumName(TypeInfo(TlgoEDekGateType), ComboBoxJPKPCRodzBram.ItemIndex);
      //WriteStr(S, TlgoEDekGateType(ComboBoxJPKPCRodzBram.ItemIndex));
      Debug('Bramka (klucz rsa): ' + S);

      DebugCert(Certyfikaty[ComboBoxJPKCert.ItemIndex]);

      JPK.SignCertificate(Certyfikaty[ComboBoxJPKCert.ItemIndex],
        TlgoEDekGateType(ComboBoxJPKPCRodzBram.ItemIndex), CheckBoxJPKPCAdHoc.Checked,
        IStream, OStream, InitUp);
      Debug('Podpisano');

      Debug('Zapis InitUpload do pliku: ' + FileNameEditJPKPCInitUpload.Text);
      QuickSave(FileNameEditJPKPCInitUpload.Text, InitUp);
    except
      on E: EAbort do
      begin
        Debug('Anulowano');
        MessageDlg('Anulowano', mtInformation, [mbOK], 0);
      end;
      on E: Exception do
      begin
        Debug('B³¹d podzas podpisywaania (%s): %s', [E.ClassName, E.Message]);
        MessageDlg(Format('B³¹d podzas podpisywaania (%s): %s', [E.ClassName, E.Message]), mtError, [mbOK], 0);
      end;
    end;
  finally
    if Assigned(IStream) then
      IStream.Free;
    if Assigned(OStream) then
      OStream.Free;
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
    Debug('B£¥D: Brak wybranego certyfikatu.');
    MessageDlg('Brak wybranego certyfikatu.', mtError, [mbOK], 0);
    Exit;
  end;

  try
    Debug('Plik wej: ' + FileNameEditEDPCWej.Text);
    Wej := QuickLoad(FileNameEditEDPCWej.Text);

    DebugCert(Certyfikaty[ComboBoxEdekCert.ItemIndex]);
    Debug('Podpisywanie');
    EDek.PodpiszCertyfikatem(Wej, Certyfikaty[ComboBoxEdekCert.ItemIndex], Wyj);

    Debug('Plik wyj: ' + FileNameEditEDPCWyj.Text);
    QuickSave(FileNameEditEDPCWyj.Text, Wyj);

    Debug('Podpisano');
  except
    on E: EAbort do
    begin
      Debug('Anulowano');
      MessageDlg('Anulowano', mtInformation, [mbOK], 0);
    end;
    on E: Exception do
    begin
      Debug('B³¹d podzas podpisywaania (%s): %s', [E.ClassName, E.Message]);
      MessageDlg(Format('B³¹d podzas podpisywaania (%s): %s', [E.ClassName, E.Message]), mtError, [mbOK], 0);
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
    Debug('Plik wej: ' + FileNameEditEDPAWej.Text);
    Wej := QuickLoad(FileNameEditEDPAWej.Text);

    DebugAuth(EditEDPImie.Text, EditEDPNazwisko.Text, EditEDPNIP.Text,
      DateTimePickerEDPDataU.Date, StrToCurr(FloatSpinEditEDPKwota.Text));
    Debug('Podpisywanie');

    EDek.PodpiszDanymiAut(Wej, AnsiToUtf8(EditEDPImie.Text), AnsiToUtf8(EditEDPNazwisko.Text),
      EditEDPNIP.Text, DateTimePickerEDPDataU.Date, StrToCurr(FloatSpinEditEDPKwota.Text),
      Wyj);

    Debug('Plik wyj: ' + FileNameEditEDPAWyj.Text);
    QuickSave(FileNameEditEDPAWyj.Text, Wyj);

    Debug('Podpisano');
  except
    on E: Exception do
    begin
      Debug('B³¹d podzas podpisywaania (%s): %s', [E.ClassName, E.Message]);
      MessageDlg(Format('B³¹d podzas podpisywaania (%s): %s', [E.ClassName, E.Message]), mtError, [mbOK], 0);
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
  Debug('Wyœlij eDeklaracjê', True);
  if ComboBoxEDBRodzBram.ItemIndex < 0 then
  begin
    MessageDlg('Proszê wybraæ rodzaj bramki.', mtInformation, [mbOK], 0);
    Exit;
  end;
  if ComboBoxEDBRodzPodp.ItemIndex < 0 then
  begin
    MessageDlg('Proszê wybraæ rodzaj podpisu, jakim podpisano deklaracjê', mtInformation, [mbOK], 0);
    Exit;
  end;

  try
    Debug('Plik wej: ' + FileNameEditEDBPlikWej.Text);
    Dane := QuickLoad(FileNameEditEDBPlikWej.Text);

    S := GetEnumName(TypeInfo(TlgoEDekGateType), ComboBoxEDBRodzBram.ItemIndex);
    //Str(TlgoEDekGateType(ComboBoxEDBRodzBram.ItemIndex), S);
    Debug('Bramka: ' + S);
    S := GetEnumName(TypeInfo(TlgoEDekSignType), ComboBoxEDBRodzPodp.ItemIndex);
    //Str(TlgoEDekSignType(ComboBoxEDBRodzPodp.ItemIndex), S);
    Debug('Podpis: ' + S);

    Debug('Wysy³anie');

    EDek.Wyslij(Dane, TlgoEDekGateType(ComboBoxEDBRodzBram.ItemIndex),
      TlgoEDekSignType(ComboBoxEDBRodzPodp.ItemIndex), NrRef, Status, Opis);

    Debug('Status: ' + IntToStr(Status));
    Debug('Opis: ' + Utf8ToAnsi(Opis));
    Debug('Nr ref.: ' + NrRef);

    if (Status >= 100) and (Status <= 399) then
    begin
      EditEDBNrRef.Text := NrRef;
      Debug('Wys³ano');
    end
    else
      Debug('NIE wys³ano');
  except
    on E: Exception do
    begin
      Debug('B³¹d podczas wysy³ania eDeklaracji (%s): %s', [E.ClassName, E.Message]);
      MessageDlg(Format('B³¹d podczas wysy³ania eDeklaracji (%s): %s', [E.ClassName, E.Message]), mtError, [mbOK], 0);
    end;
  end;
end;

procedure TForm1.ButtonEDBUPOClick(Sender: TObject);
var
  Status: Integer;
  S: String;
  Opis, UPO: UTF8String;
begin
  Debug('SprawdŸ status eDeklaracji / pobierz UPO', True);
  if EditEDBNrRef.Text = '' then
  begin
    MessageDlg('WprowadŸ nr referencyjny', mtInformation, [mbOK], 0);
    Exit;
  end;
  if ComboBoxEDBRodzBramUPO.ItemIndex < 0 then
  begin
    MessageDlg('Wybierz rodzaj bramki', mtInformation, [mbOK], 0);
    Exit;
  end;

  try
    Debug('Nr ref: ' + EditEDBNrRef.Text);
    S := GetEnumName(TypeInfo(TlgoEDekGateType), ComboBoxEDBRodzBramUPO.ItemIndex);
    //Str(TlgoEDekGateType(ComboBoxEDBRodzBramUPO.ItemIndex), S);
    Debug('Bramka: ' + S);
    Debug('Sprawdzanie statusu');

    EDek.PobierzUPO(EditEDBNrRef.Text, TlgoEDekGateType(ComboBoxEDBRodzBramUPO.ItemIndex), Status, Opis, UPO);

    Debug('Status: ' + IntToStr(Status));
    Debug('Opis: ' + Utf8ToAnsi(Opis));

    if Status = 200 then
    begin
      Debug('Pobrano UPO');
      Debug('UPO zapisano do: ' + FileNameEditEDBPlikWyj.Text);
      QuickSave(FileNameEditEDBPlikWyj.Text, UPO);
    end
    else
      Debug('NIE pobrano UPO');
  except
    on E: Exception do
    begin
      Debug('B³¹d podczas sprawdzania statusu eDeklaracji (%s): %s', [E.ClassName, E.Message]);
      MessageDlg(Format('B³¹d podczas sprawdzania statusu eDeklaracji (%s): %s', [E.ClassName, E.Message]), mtError, [mbOK], 0);
    end;
  end;
end;

procedure TForm1.ButtonCertReloadClick(Sender: TObject);
begin
  LoadCertList;
end;

procedure TForm1.ButtonObjShowClick(Sender: TObject);
begin
  if ListViewObj.Selected <> nil then
    ShowObject(TObject(ListViewObj.Selected.Data));
end;

procedure TForm1.ButtonObjCleaClick(Sender: TObject);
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

procedure TForm1.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  ButtonObjCleaClick(nil);
end;

procedure TForm1.ButtonObjCountClick(Sender: TObject);
begin
  Debug('Ilosc obiektow: ' + IntToStr(lgpDbgObjectCount), True);
end;

procedure TForm1.ButtonPKCS11InfoClick(Sender: TObject);
begin
  Debug('Info o bibliotece PKCS11:', True);
  try
    with TlgoPKCS11CertificateSigner(Signer).GetInfo do
    begin
      Debug('Wersja Cryptokit: ' + CryptokitVersionStr);
      Debug('ID producenta: ' + Utf8ToAnsi(ManufacturerID));
      Debug('Wersja biblioteki: ' + LibraryVersionStr);
      Debug('Opis biblioteki: ' + Utf8ToAnsi(LibraryDescription));
      Free;
    end;
  except
    on E: Exception do
    begin
      Debug('B³¹d podczas pobierania informacji o bibliotece PKCS11: ' + E.Message);
      MessageDlg('B³¹d podczas pobierania informacji o bibliotece PKCS11: ' + E.Message, mtError, [mbOK], 0);
    end;
  end;
end;

function PKCS11SlotFlagsToStr(AFlags: TlgPKCS11SlotFlags): String;
var
  F: TlgPKCS11SlotFlag;
begin
  Result := '';
  for F := Low(TlgPKCS11SlotFlag) to High(TlgPKCS11SlotFlag) do
    if F in AFlags then
      Result := Result + GetEnumName(TypeInfo(TlgPKCS11SlotFlag), Ord(F)) + ',';
end;

function PKCS11TokenFlagsToStr(AFlags: TlgPKCS11TokenFlags): String;
var
  F: TlgPKCS11TokenFlag;
begin
  Result := '';
  for F := Low(TlgPKCS11TokenFlag) to High(TlgPKCS11TokenFlag) do
    if F in AFlags then
      Result := Result + GetEnumName(TypeInfo(TlgPKCS11TokenFlag), Ord(F)) + ',';
end;

function PKCS11SessionFlagsToStr(AFlags: TlgPKCS11SessionFlags): String;
var
  F: TlgPKCS11SessionFlag;
begin
  Result := '';
  for F := Low(TlgPKCS11SessionFlag) to High(TlgPKCS11SessionFlag) do
    if F in AFlags then
      Result := Result + GetEnumName(TypeInfo(TlgPKCS11SessionFlag), Ord(F)) + ',';
end;

procedure TForm1.ButtonPKCS11SlotsClick(Sender: TObject);
var
  Slots: TlgoPKCS11SlotInfoList;
  Info: TlgoPKCS11SlotInfo;
  I: Integer;
  SFlags: TlgPKCS11SlotFlags;
  TFlags: TlgPKCS11TokenFlags;
begin
  Slots := nil;
  Debug('Lista slotów PKCS11', True);
  try
    try
      Slots := TlgoPKCS11CertificateSigner(Signer).GetSlots(False);
      Debug('Lista slotów: ' + IntToStr(Slots.Count));
      for I := 0 to Slots.Count - 1 do
      begin
        Info := Slots.Items[I];
        Debug('Slot ' + IntToStr(I));
        Debug('  SlotDescription: ' + Utf8ToAnsi(Info.SlotDescription));
        Debug('  ManufacturerID: ' + Info.ManufacturerID);
        SFlags := Info.Flags;
        //Debug('  Flags: ' + SetToString(PTypeInfo(TypeInfo(TlgPKCS11SlotFlags)), @SFlags));
        Debug('  Flags:' + PKCS11SlotFlagsToStr(SFlags));
        Debug('  HardwareVersion: ' + Info.HardwareVersionStr);
        Debug('  FirmwareVersion: ' + Info.FirmwareVersionStr);
        Debug('  TokenPresent: ' + BoolToStr(Info.TokenPresent));
        if Info.TokenInfo <> nil then
        begin
          Debug('  TokenInfo:');
          Debug('    TokenLabel:' + Utf8ToAnsi(Info.TokenInfo.TokenLabel));
          Debug('    ManufacturerID:' + Info.TokenInfo.ManufacturerID);
          Debug('    Model:' + Utf8ToAnsi(Info.TokenInfo.Model));
          Debug('    SerialNumber:' + Info.TokenInfo.SerialNumber);
          TFlags := Info.TokenInfo.Flags;
          //Debug('    Flags:' + SetToString(PTypeInfo(TypeInfo(TlgPKCS11TokenFlags)), @TFlags));
          Debug('    Flags:' + PKCS11TokenFlagsToStr(TFlags));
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
        Debug('B³¹d podczas próby pobrania listy slotów: ' + E.Message);
        MessageDlg('B³¹d podczas próby pobrania listy slotów: ' + E.Message, mtError, [mbOK], 0);
      end;
    end;
  finally
    if Assigned(Slots) then
      Slots.Free;
  end;
end;

procedure TForm1.ButtonPKCS11SesStartClick(Sender: TObject);
begin
  if ComboBoxPKCS11Cert.ItemIndex < 0 then
  begin
    MessageDlg('Wybierz certyfikat', mtInformation, [mbOK], 0);
    Exit;
  end;
  Debug('PKCS11: Rozpocznij sesjê dla certyfikatu (' + IntToStr(ComboBoxPKCS11Cert.ItemIndex) + '): ' + Utf8ToAnsi(Certyfikaty[ComboBoxPKCS11Cert.ItemIndex].DisplayName), True);
  try
    if Assigned(TlgoPKCS11Certificate(Certyfikaty[ComboBoxPKCS11Cert.ItemIndex]).Session{$IF CompilerVersion >= 18.0}.ExtObject{$IFEND}) then
    begin
      Debug('Sesja ju¿ zosta³a rozpoczêta');
      MessageDlg('Sesja ju¿ zosta³a rozpoczêta', mtInformation, [mbOK], 0);
      Exit;
    end;
    TlgoPKCS11CertificateSigner(Signer).SessionStart(TlgoPKCS11Certificate(Certyfikaty[ComboBoxPKCS11Cert.ItemIndex]));
    Debug('Nowa sesja rozpoczêta');
  except
    on E: Exception do
    begin
      Debug('B³¹d podczas próby rozpoczêcia sesji: ' + E.Message);
      MessageDlg('B³¹d podczas próby rozpoczêcia sesji: ' + E.Message, mtError, [mbOK], 0);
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
  Debug('PKCS11: Zaloguj (' + IntToStr(ComboBoxPKCS11Cert.ItemIndex) + '): ' + Utf8ToAnsi(Certyfikaty[ComboBoxPKCS11Cert.ItemIndex].DisplayName), True);
  try
    if TlgoPKCS11Certificate(Certyfikaty[ComboBoxPKCS11Cert.ItemIndex]).Session{$IF CompilerVersion >= 18.0}.ExtObject{$IFEND} = nil then
    begin
      Debug('Sesja nie zosta³a rozpoczêta');
      MessageDlg('Sesja nie zosta³a rozpoczêta', mtInformation, [mbOK], 0);
      Exit;
    end;
    {$IF CompilerVersion >= 18.0}
    TlgoPKCS11Certificate(Certyfikaty[ComboBoxPKCS11Cert.ItemIndex]).Session.Login(EditPKCS11PIN.Text, TlgPKCS11UserType(ComboBoxPKCS11UserType.ItemIndex));
    {$ELSE}
    TlgoPKCS11Session.Login(TlgoPKCS11Certificate(Certyfikaty[ComboBoxPKCS11Cert.ItemIndex]).Session, EditPKCS11PIN.Text, TlgPKCS11UserType(ComboBoxPKCS11UserType.ItemIndex));
    {$IFEND}
    Debug('Zalogowano');
  except
    on E: Exception do
    begin
      Debug('B³¹d podczas próby zalogowania: ' + E.Message);
      MessageDlg('B³¹d podczas próby zalogowania: ' + E.Message, mtError, [mbOK], 0);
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
  Debug('PKCS11: Wyloguj (' + IntToStr(ComboBoxPKCS11Cert.ItemIndex) + '): ' + Utf8ToAnsi(Certyfikaty[ComboBoxPKCS11Cert.ItemIndex].DisplayName), True);
  try
    if TlgoPKCS11Certificate(Certyfikaty[ComboBoxPKCS11Cert.ItemIndex]).Session{$IF CompilerVersion >= 18.0}.ExtObject{$IFEND} = nil then
    begin
      Debug('Sesja nie zosta³a rozpoczêta');
      MessageDlg('Sesja nie zosta³a rozpoczêta', mtInformation, [mbOK], 0);
      Exit;
    end;
    {$IF CompilerVersion >= 18.0}
    TlgoPKCS11Certificate(Certyfikaty[ComboBoxPKCS11Cert.ItemIndex]).Session.Logout;
    {$ELSE}
    TlgoPKCS11Session.Logout(TlgoPKCS11Certificate(Certyfikaty[ComboBoxPKCS11Cert.ItemIndex]).Session);
    {$IFEND}
    Debug('Wylogowano');
  except
    on E: Exception do
    begin
      Debug('B³¹d podczas próby wylogowania: ' + E.Message);
      MessageDlg('B³¹d podczas próby wylogowania: ' + E.Message, mtError, [mbOK], 0);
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
  Debug('PKCS11: Zakoñcz sesjê (' + IntToStr(ComboBoxPKCS11Cert.ItemIndex) + '): ' + Utf8ToAnsi(Certyfikaty[ComboBoxPKCS11Cert.ItemIndex].DisplayName), True);
  try
    if TlgoPKCS11Certificate(Certyfikaty[ComboBoxPKCS11Cert.ItemIndex]).Session{$IF CompilerVersion >= 18.0}.ExtObject{$IFEND} = nil then
    begin
      Debug('Sesja nie zosta³a rozpoczêta');
      MessageDlg('Sesja nie zosta³a rozpoczêta', mtInformation, [mbOK], 0);
      Exit;
    end;
    TlgoPKCS11CertificateSigner(Signer).SessionClose(TlgoPKCS11Certificate(Certyfikaty[ComboBoxPKCS11Cert.ItemIndex]).Session{$IF CompilerVersion >= 18.0}.ExtObject{$IFEND});
    Debug('Sesja zakoñczona');
  except
    on E: Exception do
    begin
      Debug('B³¹d podczas próby zamkniêcia sesji: ' + E.Message);
      MessageDlg('B³¹d podczas próby zamkniêcia sesji: ' + E.Message, mtError, [mbOK], 0);
    end;
  end;
end;

procedure TForm1.ButtonPKCS11SesInfoClick(Sender: TObject);
begin
  if ComboBoxPKCS11Cert.ItemIndex < 0 then
  begin
    MessageDlg('Wybierz certyfikat', mtInformation, [mbOK], 0);
    Exit;
  end;
  Debug('PKCS11: Info o sesji (' + IntToStr(ComboBoxPKCS11Cert.ItemIndex) + '): ' + Utf8ToAnsi(Certyfikaty[ComboBoxPKCS11Cert.ItemIndex].DisplayName), True);
  if TlgoPKCS11Certificate(Certyfikaty[ComboBoxPKCS11Cert.ItemIndex]).Session{$IF CompilerVersion >= 18.0}.ExtObject{$IFEND} = nil then
  begin
    Debug('Sesja nie zosta³a rozpoczêta');
    MessageDlg('Sesja nie zosta³a rozpoczêta', mtInformation, [mbOK], 0);
    Exit;
  end;
  try
    {$IF CompilerVersion >= 18.0}
    with TlgoPKCS11Certificate(Certyfikaty[ComboBoxPKCS11Cert.ItemIndex]).Session do
    begin
      Debug('State: ' + GetEnumName(TypeInfo(TlgPKCS11SessionState), Ord(State)));
      Debug('Flags: ' + PKCS11SessionFlagsToStr(Flags));
    end;
    {$ELSE}
    Debug('State: ' + GetEnumName(TypeInfo(TlgPKCS11SessionState), Ord(TlgoPKCS11Session.GetState(TlgoPKCS11Certificate(Certyfikaty[ComboBoxPKCS11Cert.ItemIndex]).Session))));
    Debug('Flags: ' + PKCS11SessionFlagsToStr(TlgoPKCS11Session.Flags(TlgoPKCS11Certificate(Certyfikaty[ComboBoxPKCS11Cert.ItemIndex]).Session)));
    {$IFEND}
  except
    on E: Exception do
    begin
      Debug('B³¹d podczas próby pobrania informacji o sesji: ' + E.Message);
      MessageDlg('B³¹d podczas próby pobrania informacji o sesji: ' + E.Message, mtError, [mbOK], 0);
    end;
  end;
end;

procedure TForm1.ButtonXMLVerAddClick(Sender: TObject);
begin
  Debug('Dodawanie schematu', True);
  SetupValidator;
  with TForm3.Create(Self) do
  begin
    if ShowModal = mrOK then
      XValidator.AddSchema(EditNS.Text, FileNameEditRes.Text);
    Debug('Dodano schemat:');
    Debug('NS: ' + EditNS.Text);
    Debug('Zasób: ' + FileNameEditRes.Text);
    Free;
  end;
end;

procedure TForm1.ButtonXMLVerClick(Sender: TObject);
var
  Errors: TlgoXMLValidationErrors;
  XDoc: TlgoXMLReader;
  I: Integer;
begin
  Errors := nil;
  XDoc := nil;
  if FileNameEditXMLVer.Text = '' then
  begin
    MessageDlg('WprowadŸ nazwê pliku do weryfikacji.', mtInformation, [mbOK], 0);
    Exit;
  end;
  Debug('Weryfikacja pliku', True);
  Debug('Plik: ' + FileNameEditXMLVer.Text);
  SetupValidator;
  try
    try
      XDoc := TlgoXMLReader.CreateFromFile(RDRCLS[RadioGroupXMLVal.ItemIndex], FileNameEditXMLVer.Text);
      if XValidator.Validate(XDoc, Errors) then
        Debug('Jest poprawny')
      else
      begin
        Debug('NIE jest poprawny');
        Debug('B³êdy:');
        for I := 0 to Errors.Count - 1 do
        begin
          Debug('Nr b³êdu: ' + IntToStr(Errors.Items[I].ErrorCode));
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
        Debug('B³¹d podzas walidacji XML (%s): %s', [E.ClassName, E.Message]);
        MessageDlg(Format('B³¹d podzas walidacji XML (%s): %s', [E.ClassName, E.Message]), mtError, [mbOK], 0);
      end;
    end;
  finally
    if Assigned(Errors) then
      Errors.Free;
    if Assigned(XDoc) then
      XDoc.Free;
  end;
end;

procedure TForm1.ButtonXMLTransAddClick(Sender: TObject);
begin
  Debug('Dodawanie szablonu', True);
  SetupTrans;
  with TForm3.Create(Self) do
  begin
    if ShowModal = mrOK then
      XTrans.AddStyle(EditNS.Text, FileNameEditRes.Text);
    Debug('Dodano szablon:');
    Debug('NS: ' + EditNS.Text);
    Debug('Zasób: ' + FileNameEditRes.Text);
    Free;
  end;
end;

procedure TForm1.ButtonXMLTransClick(Sender: TObject);
var
  XDoc: TlgoXMLReader;
  FS: TFileStream;
begin
  XDoc := nil;
  FS := nil;
  SetupTrans;
  if (FileNameEditXMLTransSrc.Text = '') or (FileNameEditXMLTransDst.Text = '') then
  begin
    MessageDlg('WprowadŸ nazwê pliku.', mtInformation, [mbOK], 0);
    Exit;
  end;
  Debug('Transformacja XML na podstawie XSLT', True);
  Debug('Plik wejœciowy: ' + FileNameEditXMLTransSrc.Text);
  try
    try
      XDoc := TlgoXMLReader.CreateFromFile(RDRCLS[RadioGroupXMLVal.ItemIndex], FileNameEditXMLTransSrc.Text);
      FS := TFileStream.Create(FileNameEditXMLTransDst.Text, fmCreate);
      XTrans.Transform(XDoc, FS);
      Debug('Zapisano do pliku: ' + FileNameEditXMLTransDst.Text);
      if CheckBoxXMLTransOpen.Checked then
        ShellExecute(0, nil, PChar(FileNameEditXMLTransDst.Text), nil, nil, SW_SHOWNORMAL);
    except
      on E: Exception do
      begin
        Debug('B³¹d podzas transformacji XSLT (%s): %s', [E.ClassName, E.Message]);
        MessageDlg(Format('B³¹d podzas transformacji XSLT (%s): %s', [E.ClassName, E.Message]), mtError, [mbOK], 0);
      end;
    end;
  finally
    if Assigned(FS) then
      FS.Free;
    if Assigned(XDoc) then
      XDoc.Free;
  end;
end;

end.

