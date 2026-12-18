unit Unit1;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, ComCtrls, StdCtrls, ExtCtrls, CheckLst, Menus, Contnrs, Spin, Grids,
  LibGovPL4Intf, LibGovPL4Backend, LibGovPL4XAdES, LibGovPL4KSeF2, LibGovPL4KSeFObj2;

type
  {$IFDEF CPUX64}
  PtrInt = Int64;
  PtrUInt = QWord;
  {$ELSE}
  PtrInt = Longint;
  PtrUInt = LongWord;
  {$ENDIF}

type
  TForm1 = class(TForm)
    Splitter1: TSplitter;
    Panel5: TPanel;
    Splitter2: TSplitter;
    Panel6: TPanel;
    ListViewObj: TListView;
    ButtonObjShow: TButton;
    ButtonObjClea: TButton;
    ButtonObjCount: TButton;
    MemoLog: TMemo;
    PageControlMain: TPageControl;
    TabSheetSetup: TTabSheet;
    Panel2: TPanel;
    ButtonSetup: TButton;
    GroupBoxSetupCertSign: TGroupBox;
    CheckListBoxSigners: TCheckListBox;
    Label1: TLabel;
    FileNameEditLibPKCS11: TEdit;
    ButtonLibPKCS11Sel: TButton;
    GroupBoxKSeFSetup: TGroupBox;
    Label2: TLabel;
    Label3: TLabel;
    Label4: TLabel;
    Label5: TLabel;
    Label6: TLabel;
    Label7: TLabel;
    ComboBoxHTTPCli: TComboBox;
    ComboBoxRandGen: TComboBox;
    ComboBoxBase64: TComboBox;
    ComboBoxSHA256: TComboBox;
    ComboBoxAES256: TComboBox;
    ComboBoxRSAEnc: TComboBox;
    TabSheetCert: TTabSheet;
    Panel3: TPanel;
    ButtonShowCert: TButton;
    ButtonCertWybierz: TButton;
    ButtonCertReload: TButton;
    ListViewCert: TListView;
    TabSheetPKCS11: TTabSheet;
    GroupBox23: TGroupBox;
    ButtonPKCS11Info: TButton;
    ButtonPKCS11Slots: TButton;
    GroupBox24: TGroupBox;
    Label124: TLabel;
    Label125: TLabel;
    Label126: TLabel;
    ComboBoxPKCS11Cert: TComboBox;
    EditPKCS11PIN: TEdit;
    ButtonPKCS11SesStart: TButton;
    ButtonPKCS11SesLogin: TButton;
    ButtonPKCS11SesLogout: TButton;
    ButtonPKCS11SesClose: TButton;
    ButtonPKCS11SesInfo: TButton;
    ComboBoxPKCS11UserType: TComboBox;
    OpenDialog1: TOpenDialog;
    SaveDialog1: TSaveDialog;
    PopupMenuSigners: TPopupMenu;
    PopupMenuKeys: TPopupMenu;
    OpenDialogKey: TOpenDialog;
    ButtonCertLoadFromFile: TButton;
    TabSheetKSeF2Auth: TTabSheet;
    ScrollBox1: TScrollBox;
    GroupBoxKSeFA1: TGroupBox;
    Label60: TLabel;
    ComboBoxKSeFABramka: TComboBox;
    Label18: TLabel;
    EditKSeFAIdentifier: TEdit;
    Label19: TLabel;
    ComboBoxKSeFAIdentifierType: TComboBox;
    GroupBox21: TGroupBox;
    Label69: TLabel;
    EditKSeFAAccessToken: TEdit;
    Label71: TLabel;
    Label72: TLabel;
    Label73: TLabel;
    ButtonKSeFASessionSet: TButton;
    EditKSeFARefreshToken: TEdit;
    DateTimePickerKSeFAAccessTokenValidUntil: TDateTimePicker;
    DateTimePickerKSeFARefreshTokenValidUntil: TDateTimePicker;
    GroupBoxKSeFA2: TGroupBox;
    Label20: TLabel;
    Label21: TLabel;
    ComboBoxACertificate: TComboBox;
    ComboBoxKSeFASubjectType: TComboBox;
    ButtonKSeFAXAdES: TButton;
    GroupBoxKSeFA3: TGroupBox;
    GroupBox12: TGroupBox;
    Label23: TLabel;
    ComboBoxKSeFASubjectTypeExt: TComboBox;
    Label24: TLabel;
    FileNameEditKSeFAOutXades: TEdit;
    ButtonKSeFAXAdESSave: TButton;
    GroupBox13: TGroupBox;
    Label25: TLabel;
    FileNameEditKSeFAInXades: TEdit;
    ButtonKSeFAXAdESExt: TButton;
    GroupBoxKSeFA5: TGroupBox;
    ButtonKSeFAStatus: TButton;
    ButtonKSeFATokenRedem: TButton;
    ButtonKSeFATokenRefresh: TButton;
    GroupBoxKSeFA6: TGroupBox;
    ButtonKSeFASessions: TButton;
    ButtonKSeFASessionTermCur: TButton;
    Label26: TLabel;
    EditKSeFASessionRefNo: TEdit;
    ButtonKSeFASessionTerm: TButton;
    GroupBoxKSeFA4: TGroupBox;
    Label22: TLabel;
    EditKSeFATokenKsef: TEdit;
    ButtonKSeFATokenKsef: TButton;
    TabSheetKSeFInteractive: TTabSheet;
    ScrollBox4: TScrollBox;
    GroupBox9: TGroupBox;
    ButtonKSeFIClose: TButton;
    GroupBox8: TGroupBox;
    Label31: TLabel;
    FileNameEditKSeFIDoc: TEdit;
    CheckBoxKSeFIOffline: TCheckBox;
    Label32: TLabel;
    EditKSeFIHashOfCorrectedInvoice: TEdit;
    ButtonKSeFISend: TButton;
    GroupBox7: TGroupBox;
    Label27: TLabel;
    Label28: TLabel;
    Label29: TLabel;
    Label30: TLabel;
    ComboBoxIFormCode: TComboBox;
    EditKSeFIFormCodeSystemCode: TEdit;
    EditKSeFIFormCodeSchemaVersion: TEdit;
    EditKSeFIFormCodeValue: TEdit;
    ButtonKSeFIOpen: TButton;
    ButtonFileNameEditKSeFIDoc: TButton;
    TabSheetKSeFBatch: TTabSheet;
    ScrollBox7: TScrollBox;
    GroupBoxKSeFB1: TGroupBox;
    Label63: TLabel;
    Label64: TLabel;
    Label65: TLabel;
    Label66: TLabel;
    ComboBoxBFormCode: TComboBox;
    EditKSeFBFormCodeSystemCode: TEdit;
    EditKSeFBFormCodeSchemaVersion: TEdit;
    EditKSeFBFormCodeValue: TEdit;
    ButtonKSeFBPrepare: TButton;
    FileNameEditKSeFBZIPIn: TEdit;
    Label67: TLabel;
    GroupBox20: TGroupBox;
    StringGridKSeFBEncOutFiles: TStringGrid;
    Label68: TLabel;
    SpinEditKSeFBPartSize: TSpinEdit;
    GroupBoxKSeFB2: TGroupBox;
    ButtonKSeFBOpen: TButton;
    GroupBoxKSeFB3: TGroupBox;
    ButtonKSeFBSend: TButton;
    Label70: TLabel;
    SpinEditKSeFBPartNumber: TSpinEdit;
    GroupBoxKSeFB4: TGroupBox;
    Button2: TButton;
    ButtonFileNameEditKSeFBZIPIn: TButton;
    TabSheetKSeFStatus: TTabSheet;
    ScrollBox5: TScrollBox;
    GroupBox10: TGroupBox;
    Label33: TLabel;
    ComboBoxKSeFSSessionType: TComboBox;
    SpinEditKSeFSPageSize1: TSpinEdit;
    Label34: TLabel;
    Label35: TLabel;
    EditKSeFSReferenceNumber: TEdit;
    Label36: TLabel;
    DateTimePickerKSeFSCreatedFrom: TDateTimePicker;
    DateTimePickerKSeFSCreatedTo: TDateTimePicker;
    Label37: TLabel;
    Label38: TLabel;
    Label39: TLabel;
    DateTimePickerKSeFSClosedFrom: TDateTimePicker;
    DateTimePickerKSeFSClosedTo: TDateTimePicker;
    Label40: TLabel;
    Label41: TLabel;
    DateTimePickerKSeFSModifiedFrom: TDateTimePicker;
    DateTimePickerKSeFSModifiedTo: TDateTimePicker;
    CheckGroupKSeFSSesionStatuses: TCheckListBox;
    Label42: TLabel;
    EditKSeFSContinuationToken: TEdit;
    ButtonKSeFSessions: TButton;
    GroupBox11: TGroupBox;
    Label43: TLabel;
    EditKSeFSReferenceNumber2: TEdit;
    ButtonKSeFSession: TButton;
    GroupBox14: TGroupBox;
    ButtonKSeFSessionsInvoice: TButton;
    Label44: TLabel;
    EditKSeFSContinuationToken1: TEdit;
    Label45: TLabel;
    EditKSeFSReferenceNumber1: TEdit;
    Label46: TLabel;
    SpinEditKSeFS1PageSize1: TSpinEdit;
    GroupBox15: TGroupBox;
    Label47: TLabel;
    EditKSeFSReferenceNumber3: TEdit;
    ButtonKSeFSessionInvoice: TButton;
    EditKSeFSInvoiceReferenceNumber: TEdit;
    Label48: TLabel;
    GroupBox16: TGroupBox;
    ButtonKSeFSessionsInvoiceFailed: TButton;
    Label49: TLabel;
    EditKSeFSContinuationToken2: TEdit;
    Label50: TLabel;
    EditKSeFSReferenceNumber4: TEdit;
    Label51: TLabel;
    SpinEditKSeFS1PageSize2: TSpinEdit;
    Label8: TLabel;
    TabSheetKSeFUpo: TTabSheet;
    ScrollBox6: TScrollBox;
    GroupBox18: TGroupBox;
    Label55: TLabel;
    EditKSeFUReferenceNumber1: TEdit;
    Label56: TLabel;
    EditKSeFUInvoiceReferenceNumber: TEdit;
    ButtonKSeFUPobierz1: TButton;
    FileNameEditKSeFUFile1: TEdit;
    Label57: TLabel;
    GroupBox17: TGroupBox;
    Label52: TLabel;
    EditKSeFUReferenceNumber: TEdit;
    Label53: TLabel;
    EditKSeFUKSefNumber: TEdit;
    ButtonKSeFUPobierz: TButton;
    FileNameEditKSeFUFile: TEdit;
    Label54: TLabel;
    GroupBox19: TGroupBox;
    Label58: TLabel;
    EditKSeFUReferenceNumber2: TEdit;
    Label61: TLabel;
    EditKSeFUUpoReferenceNumber2: TEdit;
    ButtonKSeFUPobierz2: TButton;
    FileNameEditKSeFUFile2: TEdit;
    Label62: TLabel;
    ButtonFileNameEditKSeFUFile: TButton;
    ButtonFileNameEditKSeFUFile1: TButton;
    ButtonFileNameEditKSeFUFile2: TButton;
    TabSheetKSeFDownload: TTabSheet;
    ScrollBox8: TScrollBox;
    GroupBox22: TGroupBox;
    Label74: TLabel;
    EditKSeFDKsefNumber: TEdit;
    Label75: TLabel;
    FileNameEditKSeFDOutFile: TEdit;
    ButtonKSeFDDownload: TButton;
    GroupBox25: TGroupBox;
    Label76: TLabel;
    ComboBoxKSeFDFSubjectType: TComboBox;
    GroupBox26: TGroupBox;
    Label77: TLabel;
    ComboBoxKSeFDFDateType: TComboBox;
    Label78: TLabel;
    Label79: TLabel;
    DateTimePickerKSeFDFFrom: TDateTimePicker;
    DateTimePickerKSeFDFTo: TDateTimePicker;
    Label80: TLabel;
    EditKSeFDFKsefNumber: TEdit;
    GroupBox27: TGroupBox;
    Label81: TLabel;
    ComboBoxKSeFDFAmountType: TComboBox;
    Label82: TLabel;
    FloatSpinEditKSeFDFFrom: TSpinEdit;
    FloatSpinEditKSeFDFTo: TSpinEdit;
    Label83: TLabel;
    Panel1: TPanel;
    Panel4: TPanel;
    Label84: TLabel;
    EditKSeFDFSellerNip: TEdit;
    Label85: TLabel;
    EditKSeFDFBuyerIdentifierValue: TEdit;
    Label86: TLabel;
    EditKSeFDFCurrencyCodes: TEdit;
    ComboBoxKSeFDFBuyerIdentifierType: TComboBox;
    Panel7: TPanel;
    Label88: TLabel;
    ComboBoxKSeFDFIsSelfInvoicing: TComboBox;
    ComboBoxKSeFDFInvoicingMode: TComboBox;
    Label87: TLabel;
    Label89: TLabel;
    ComboBoxKSeFDFFormType: TComboBox;
    CheckGroupKSeFDFInvoiceType: TCheckListBox;
    Label90: TLabel;
    ComboBoxKSeFDFHasAttachment: TComboBox;
    ButtonKSeFDFClear: TButton;
    Label95: TLabel;
    EditKSeFDFInvoiceNumber: TEdit;
    GroupBox28: TGroupBox;
    Label91: TLabel;
    SpinEditKSeFDPageOffset: TSpinEdit;
    SpinEditKSeFDPageSize: TSpinEdit;
    Label92: TLabel;
    ButtonKSeFDMetadata: TButton;
    GroupBox29: TGroupBox;
    ButtonKSeFDExport: TButton;
    GroupBox30: TGroupBox;
    ButtonKSeFDStatus: TButton;
    Label93: TLabel;
    EditKSeFDEOperationReferenceNumber: TEdit;
    GroupBoxKSeFD1: TGroupBox;
    Label94: TLabel;
    FileNameEditKSeFDEFileName: TEdit;
    ButtonKSeFDEDownload: TButton;
    Label9: TLabel;
    ButtonFileNameEditKSeFDOutFile: TButton;
    ButtonFileNameEditKSeFDEFileName: TButton;
    TabSheetKSeFToken: TTabSheet;
    ScrollBox9: TScrollBox;
    GroupBox31: TGroupBox;
    CheckGroupKSeFTKPermisions: TCheckListBox;
    Label96: TLabel;
    EditKSeFTKDescription: TEdit;
    ButtonKSeFTKGenerate: TButton;
    GroupBox32: TGroupBox;
    CheckGroupKSeFTKStatus: TCheckListBox;
    Label97: TLabel;
    EditKSeFTKDescrFlt: TEdit;
    Label98: TLabel;
    EditKSeFTKAuthorIdentifier: TEdit;
    Label99: TLabel;
    ComboBoxKSeFTKAuthorIdentifierType: TComboBox;
    Label100: TLabel;
    SpinEditKSeFTKPageSize: TSpinEdit;
    Label101: TLabel;
    EditKSeFTKContinuationToken: TEdit;
    ButtonKSeFTKList: TButton;
    GroupBox33: TGroupBox;
    Label102: TLabel;
    EditKSeFTKSReferenceNumber: TEdit;
    ButtonKSeFTKStatus: TButton;
    GroupBox34: TGroupBox;
    Label103: TLabel;
    EditKSeFTKDReferenceNumber: TEdit;
    ButtonKSeFTKDelete: TButton;
    Label10: TLabel;
    Label11: TLabel;
    TabSheetKSeF2TestData: TTabSheet;
    ScrollBox2: TScrollBox;
    GroupBox1: TGroupBox;
    Label12: TLabel;
    Label13: TLabel;
    Label14: TLabel;
    Label15: TLabel;
    GroupBox2: TGroupBox;
    StringGridDTUPSubunits: TStringGrid;
    EditKSeFDTUPSubjectNip: TEdit;
    ComboBoxKSeFDTUPSubjectType: TComboBox;
    EditKSeFDTUPDescription: TEdit;
    DateTimePickerKSeFDTUPCreationDate: TDateTimePicker;
    ButtonKSeFDTUtworzPodmiot: TButton;
    GroupBox3: TGroupBox;
    Label16: TLabel;
    Label17: TLabel;
    Label59: TLabel;
    Label104: TLabel;
    EditKSeFDTUONip: TEdit;
    EditKSeFDTUODescription: TEdit;
    DateTimePickerKSeFDTUOCreationDate: TDateTimePicker;
    ButtonKSeFDTUtworzOsobe: TButton;
    EditKSeFDTUOPesel: TEdit;
    CheckBoxKSeFTDUOIsBailiff: TCheckBox;
    GroupBox4: TGroupBox;
    Label105: TLabel;
    EditKSeFDTUsPSubjectNip: TEdit;
    ButtonKSeFDTUsunPodmiot: TButton;
    GroupBox5: TGroupBox;
    Label106: TLabel;
    EditKSeFDTUsONip: TEdit;
    ButtonKSeFDTUsunOsobe: TButton;
    Button1: TButton;
    TabSheetKSeF2PublicKeys: TTabSheet;
    GroupBox6: TGroupBox;
    ButtonKSeFGetPublicKeyCertificates: TButton;
    ComboBoxKSeFPKCertBramka: TComboBox;
    Label107: TLabel;
    ButtonKSeFLoadKeyToken: TButton;
    ButtonKSeFLoadKeyKeyEx: TButton;
    CheckBoxKSeFAutoRefresh: TCheckBox;
    TabSheetKSeF2VerLinks: TTabSheet;
    ScrollBox10: TScrollBox;
    GroupBox35: TGroupBox;
    Label108: TLabel;
    Label109: TLabel;
    Label110: TLabel;
    Label111: TLabel;
    Label112: TLabel;
    ComboBoxKSeFLBramka1: TComboBox;
    EditKSeFLNIP1: TEdit;
    DateTimePickerKSeFLDataWyst1: TDateTimePicker;
    EditKSeFLHash1: TEdit;
    ButtonKSeFLHashGet1: TButton;
    ButtonKSeFLGen1: TButton;
    EditKSeFLLink: TEdit;
    GroupBox36: TGroupBox;
    Label113: TLabel;
    Label114: TLabel;
    Label115: TLabel;
    Label116: TLabel;
    Label117: TLabel;
    Label118: TLabel;
    Label119: TLabel;
    ComboBoxKSeFLBramka2: TComboBox;
    EditKSeFLNIP2: TEdit;
    EditKSeFLHash2: TEdit;
    ButtonKSeFLHashGet2: TButton;
    ButtonKSeFLGen2: TButton;
    EditKSeFLLink1: TEdit;
    EditKSeFLIdentifier2: TEdit;
    ComboBoxKSeFLIdentifierType2: TComboBox;
    ComboBoxLCertificate2: TComboBox;
    OpenDialogXML: TOpenDialog;
    CheckBoxKSeFDFRestrictToHwm: TCheckBox;
    Label120: TLabel;
    ComboBoxKSeFDSortOrder: TComboBox;
    GroupBox37: TGroupBox;
    Label121: TLabel;
    FileNameEditKSeFDMetaFile: TEdit;
    ButtonKSeFDMetaLoad: TButton;
    Button4: TButton;
    GroupBox39: TGroupBox;
    GroupBox40: TGroupBox;
    MemoIp4Address: TMemo;
    GroupBox41: TGroupBox;
    MemoIp4Range: TMemo;
    GroupBox42: TGroupBox;
    MemoIp4Mask: TMemo;
    ComboBoxKSeFBFormat: TComboBox;
    Label122: TLabel;
    CheckBoxKSeFDExportMetaOnly: TCheckBox;
    Label123: TLabel;
    ComboBoxKSeFDExportFormat: TComboBox;
    TabSheetKSeFColId: TTabSheet;
    ScrollBox11: TScrollBox;
    GroupBox43: TGroupBox;
    StringGridKSeFColId: TStringGrid;
    ButtonKSeFColIdAdd: TButton;
    ButtonKSeFColIdCzysc: TButton;
    ButtonColIdDodajW: TButton;
    GroupBox45: TGroupBox;
    Label131: TLabel;
    Label132: TLabel;
    Label133: TLabel;
    EditColIdIId: TEdit;
    SpinEditColIdIPage: TSpinEdit;
    ButtonKSeFColIdInvoices: TButton;
    EditColIdITok: TEdit;
    GroupBox46: TGroupBox;
    Label134: TLabel;
    Label135: TLabel;
    Label136: TLabel;
    EditColIdKIdNr: TEdit;
    SpinEditColIdKPage: TSpinEdit;
    ButtonKSeFColIdKsef: TButton;
    EditColIdKTok: TEdit;
    GroupBox44: TGroupBox;
    Label127: TLabel;
    Label128: TLabel;
    Label129: TLabel;
    Label130: TLabel;
    Label137: TLabel;
    Label138: TLabel;
    Label139: TLabel;
    DateTimePickerColIdOd: TDateTimePicker;
    DateTimePickerColIdDo: TDateTimePicker;
    EditColIdQNr: TEdit;
    SpinEditColIdOd: TSpinEdit;
    SpinEditColIdDo: TSpinEdit;
    CheckBoxColIdCtx: TCheckBox;
    ButtonKSeFColIdQuery: TButton;
    SpinEditColIdQPage: TSpinEdit;
    EditColIdQTok: TEdit;
    CheckBoxKSeFProblem: TCheckBox;
    CheckBoxWczytajCertyfikaty: TCheckBox;
    ButtonKSeFAStatusR2: TButton;
    ButtonKSeFASessionsR2: TButton;
    GroupBox47: TGroupBox;
    Label140: TLabel;
    Label141: TLabel;
    Label142: TLabel;
    Label143: TLabel;
    CheckListBoxKSeFTKPermisions: TCheckListBox;
    Edit1: TEdit;
    ButtonKSeFTKGenerateR2: TButton;
    DateTimePickerKSeFTKValidFromR2: TDateTimePicker;
    DateTimePickerKSeFTKValidToR2: TDateTimePicker;
    GroupBox48: TGroupBox;
    Label144: TLabel;
    Label145: TLabel;
    Label146: TLabel;
    Label147: TLabel;
    Label148: TLabel;
    Label149: TLabel;
    Label150: TLabel;
    Label151: TLabel;
    CheckGroupKSeFTKStatusR2: TCheckListBox;
    EditKSeFTKDescrFltR2: TEdit;
    EditKSeFTKAuthorIdentifierR2: TEdit;
    ComboBoxKSeFTKAuthorIdentifierTypeR2: TComboBox;
    SpinEditKSeFTKPageSizeR2: TSpinEdit;
    EditKSeFTKContinuationTokenR2: TEdit;
    ButtonKSeFTKListR2: TButton;
    DateTimePickerKSeFTKFValidFromR2: TDateTimePicker;
    DateTimePickerKSeFTKFValidToR2: TDateTimePicker;
    GroupBox49: TGroupBox;
    Label152: TLabel;
    EditKSeFTKSReferenceNumberR2: TEdit;
    ButtonKSeFTKStatusR2: TButton;
    GroupBox50: TGroupBox;
    Label153: TLabel;
    EditKSeFTKAReferenceNumber: TEdit;
    ButtonKSeFTKApprove: TButton;
    TabSheetKSeF2InternalIds: TTabSheet;
    ScrollBox12: TScrollBox;
    GroupBox51: TGroupBox;
    Label154: TLabel;
    Label155: TLabel;
    EditKSeFIntIdId: TEdit;
    EditKSeFIntIdName: TEdit;
    ButtonKSeFIntIdCreate: TButton;
    GroupBox52: TGroupBox;
    Label156: TLabel;
    Label157: TLabel;
    EditKSeFIntIdId1: TEdit;
    EditKSeFIntIdName1: TEdit;
    ButtonKSeFIntIdUpdate: TButton;
    GroupBox53: TGroupBox;
    Label158: TLabel;
    Label159: TLabel;
    Label160: TLabel;
    Label161: TLabel;
    EditKSeFIntIdId2: TEdit;
    EditKSeFIntIdName2: TEdit;
    ButtonKSeFIntIdQuery: TButton;
    EditKSeFIntIdContTok: TEdit;
    SpinEditKSeFIntIdPageSize: TSpinEdit;
    GroupBox54: TGroupBox;
    Label162: TLabel;
    Label163: TLabel;
    EditKSeFIntIdGNIP: TEdit;
    EditKSeFIntIdNumber: TEdit;
    ButtonKSeFIntIKdGen: TButton;
    EditKSeFIntIdGen: TEdit;
    TabSheetKSeFLimit: TTabSheet;
    GroupBox38: TGroupBox;
    ButtonKSeFLContext: TButton;
    ButtonKSeFLSubject: TButton;
    ButtonKSeFLRate: TButton;
    ButtonKSeFLTokens: TButton;
    ButtonKSeFLCerts: TButton;
    procedure FormShow(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure ButtonSetupClick(Sender: TObject);
    procedure ButtonShowCertClick(Sender: TObject);
    procedure ButtonCertWybierzClick(Sender: TObject);
    procedure ButtonCertReloadClick(Sender: TObject);
    procedure ButtonCertLoadFromFileClick(Sender: TObject);
    procedure ButtonKSeFASessionSetClick(Sender: TObject);
    procedure ButtonKSeFAXAdESClick(Sender: TObject);
    procedure ButtonKSeFAXAdESSaveClick(Sender: TObject);
    procedure ButtonKSeFAXAdESExtClick(Sender: TObject);
    procedure ButtonKSeFATokenKsefClick(Sender: TObject);
    procedure ButtonKSeFAStatusClick(Sender: TObject);
    procedure ButtonKSeFATokenRedemClick(Sender: TObject);
    procedure ButtonKSeFATokenRefreshClick(Sender: TObject);
    procedure ButtonKSeFASessionsClick(Sender: TObject);
    procedure ButtonKSeFASessionTermCurClick(Sender: TObject);
    procedure ButtonKSeFASessionTermClick(Sender: TObject);
    procedure ButtonKSeFIOpenClick(Sender: TObject);
    procedure ButtonKSeFISendClick(Sender: TObject);
    procedure ButtonKSeFICloseClick(Sender: TObject);
    procedure ButtonObjShowClick(Sender: TObject);
    procedure ButtonObjCleaClick(Sender: TObject);
    procedure ButtonObjCountClick(Sender: TObject);
    procedure ListViewObjDblClick(Sender: TObject);
    procedure ButtonFileNameEditKSeFBZIPInClick(Sender: TObject);
    procedure ButtonKSeFBPrepareClick(Sender: TObject);
    procedure ButtonKSeFBOpenClick(Sender: TObject);
    procedure ButtonKSeFBSendClick(Sender: TObject);
    procedure Button2Click(Sender: TObject);
    procedure ButtonKSeFSessionsClick(Sender: TObject);
    procedure ButtonKSeFSessionClick(Sender: TObject);
    procedure ButtonKSeFSessionsInvoiceClick(Sender: TObject);
    procedure ButtonKSeFSessionInvoiceClick(Sender: TObject);
    procedure ButtonKSeFSessionsInvoiceFailedClick(Sender: TObject);
    procedure ButtonFileNameEditKSeFUFileClick(Sender: TObject);
    procedure ButtonFileNameEditKSeFUFile1Click(Sender: TObject);
    procedure ButtonFileNameEditKSeFUFile2Click(Sender: TObject);
    procedure ButtonKSeFUPobierzClick(Sender: TObject);
    procedure ButtonKSeFUPobierz1Click(Sender: TObject);
    procedure ButtonKSeFUPobierz2Click(Sender: TObject);
    procedure ButtonFileNameEditKSeFDOutFileClick(Sender: TObject);
    procedure ButtonFileNameEditKSeFDEFileNameClick(Sender: TObject);
    procedure ButtonKSeFDDownloadClick(Sender: TObject);
    procedure ButtonKSeFDFClearClick(Sender: TObject);
    procedure ButtonKSeFDMetadataClick(Sender: TObject);
    procedure ButtonKSeFDExportClick(Sender: TObject);
    procedure ButtonKSeFDStatusClick(Sender: TObject);
    procedure ButtonKSeFDEDownloadClick(Sender: TObject);
    procedure ButtonKSeFTKGenerateClick(Sender: TObject);
    procedure ButtonKSeFTKListClick(Sender: TObject);
    procedure ButtonKSeFTKStatusClick(Sender: TObject);
    procedure ButtonKSeFTKDeleteClick(Sender: TObject);
    procedure Button1Click(Sender: TObject);
    procedure ButtonKSeFDTUtworzPodmiotClick(Sender: TObject);
    procedure ButtonKSeFDTUsunPodmiotClick(Sender: TObject);
    procedure ButtonKSeFDTUtworzOsobeClick(Sender: TObject);
    procedure ButtonKSeFDTUsunOsobeClick(Sender: TObject);
    procedure ButtonKSeFGetPublicKeyCertificatesClick(Sender: TObject);
    procedure ButtonKSeFLoadKeyTokenClick(Sender: TObject);
    procedure ButtonKSeFLoadKeyKeyExClick(Sender: TObject);
    procedure ButtonFileNameEditKSeFIDocClick(Sender: TObject);
    procedure ButtonKSeFLHashGet1Click(Sender: TObject);
    procedure ButtonKSeFLHashGet2Click(Sender: TObject);
    procedure ButtonKSeFLGen1Click(Sender: TObject);
    procedure ButtonKSeFLGen2Click(Sender: TObject);
    procedure Button4Click(Sender: TObject);
    procedure ButtonKSeFDMetaLoadClick(Sender: TObject);
    procedure ButtonKSeFColIdAddClick(Sender: TObject);
    procedure ButtonKSeFColIdCzyscClick(Sender: TObject);
    procedure ButtonColIdDodajWClick(Sender: TObject);
    procedure ButtonKSeFColIdQueryClick(Sender: TObject);
    procedure ButtonKSeFColIdInvoicesClick(Sender: TObject);
    procedure ButtonKSeFColIdKsefClick(Sender: TObject);
    procedure ButtonKSeFAStatusR2Click(Sender: TObject);
    procedure ButtonKSeFASessionsR2Click(Sender: TObject);
    procedure ButtonKSeFTKGenerateR2Click(Sender: TObject);
    procedure ButtonKSeFTKListR2Click(Sender: TObject);
    procedure ButtonKSeFTKStatusR2Click(Sender: TObject);
    procedure ButtonKSeFTKApproveClick(Sender: TObject);
    procedure ButtonKSeFIntIdCreateClick(Sender: TObject);
    procedure ButtonKSeFIntIdUpdateClick(Sender: TObject);
    procedure ButtonKSeFIntIdQueryClick(Sender: TObject);
    procedure ButtonKSeFIntIKdGenClick(Sender: TObject);
    procedure ButtonKSeFLContextClick(Sender: TObject);
    procedure ButtonKSeFLSubjectClick(Sender: TObject);
    procedure ButtonKSeFLRateClick(Sender: TObject);
    procedure ButtonKSeFLTokensClick(Sender: TObject);
    procedure ButtonKSeFLCertsClick(Sender: TObject);
  private
    { Private declarations }
    PopupSignerMode: (mUISelect, mLoad);
    procedure PopupMenuSignerClick(Sender: TObject);
    procedure CertUISelect(ASigner: TlgoCertificateSigner);
    procedure CertLoadFromFile(ASigner: TlgoCertificateSigner);
    procedure SetKSeFPagesVisible(AValue: Boolean);
    procedure PopupMenuKeysClick(Sender: TObject);
    procedure ObliczHashPliku(AHashEdit: TEdit);
    procedure UstawRegulyIP;
  public
    { Public declarations }
    CertCombos: TList;
    Signers: TObjectList;
    Certificates: TObjectList;

    HTTPClient: TlgoHTTPClient;
    XAdES: TlgoXAdES;
    KSeF: TlgoKSeF2;

    BatchRequest: TKSeF2OpenBatchSessionRequest;
    BatchResponse: TKSeF2OpenBatchSessionResponse;
    CurrentPartStream: TStream;

    ExportResponse: TKSeF2InvoiceExportStatusResponse;

    procedure KSeFRequestPartStream(Sender: TObject; APartNumber: Integer; var APartStream: TStream);

    procedure Debug(ATekst: String; ALinia: Boolean = False); overload;
    procedure Debug(ATekst: String; ADane: array of const); overload;
    procedure DebugCert(ACertyfikat: TlgoCertificate);

    procedure ReloadCerificates;
    procedure ListCertificates;

    function GenerateFilter: TKSeF2InvoiceQueryFilters;

    procedure AddObject(AObject: TObject);
    procedure DebugException(AException: Exception);
  end;

var
  Form1: TForm1;

implementation

uses
  uFormCertLoad, TypInfo, IniFiles, Unit2, LibGovPl4Obj;

{$R *.dfm}

procedure TForm1.FormShow(Sender: TObject);
var
  SL: TStringList;
  I: Integer;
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
  PageControlMain.ActivePage := TabSheetSetup;
  StringGridKSeFBEncOutFiles.Cells[0,0] := 'Nazwa pliku czê¹ci';
  StringGridDTUPSubunits.Cells[0,0] := 'subjectNip';
  StringGridDTUPSubunits.Cells[1,0] := 'description';
  CertCombos := TList.Create;
  SL := TStringList.Create;
  SL.Delimiter := ';';
  SL.DelimitedText := lgplListDrivers(LGP_CLSTYPE_CERT_SIGNER);
  for I := 0 to SL.Count - 1 do
    CheckListBoxSigners.Checked[CheckListBoxSigners.Items.Add(SL[I])] := not SameText(SL[I], 'TlgPKCS11CertificateSigner');
  SL.DelimitedText := lgplListDrivers(LGP_CLSTYPE_HTTP_CLIENT);
  ComboBoxHTTPCli.Items.AddStrings(SL);
  SL.DelimitedText := lgplListDrivers(LGP_CLSTYPE_RAND_GENERATOR);
  ComboBoxRandGen.Items.AddStrings(SL);
  SL.DelimitedText := lgplListDrivers(LGP_CLSTYPE_BASE64_ENCODER);
  ComboBoxBase64.Items.AddStrings(SL);
  SL.DelimitedText := lgplListDrivers(LGP_CLSTYPE_SHA256_HASH);
  ComboBoxSHA256.Items.AddStrings(SL);
  SL.DelimitedText := lgplListDrivers(LGP_CLSTYPE_AES256_ENC);
  ComboBoxAES256.Items.AddStrings(SL);
  SL.DelimitedText := lgplListDrivers(LGP_CLSTYPE_RSA_ENC);
  ComboBoxRSAEnc.Items.AddStrings(SL);
  SL.Free;
  if ComboBoxHTTPCli.Items.Count > 0 then
    ComboBoxHTTPCli.ItemIndex := 0;
  if ComboBoxRandGen.Items.Count > 0 then
    ComboBoxRandGen.ItemIndex := 0;
  if ComboBoxBase64.Items.Count > 0 then
    ComboBoxBase64.ItemIndex := 0;
  if ComboBoxSHA256.Items.Count > 0 then
    ComboBoxSHA256.ItemIndex := 0;
  if ComboBoxAES256.Items.Count > 0 then
    ComboBoxAES256.ItemIndex := 0;
  if ComboBoxRSAEnc.Items.Count > 0 then
    ComboBoxRSAEnc.ItemIndex := 0;
  CertCombos.Add(ComboBoxACertificate);
  CertCombos.Add(ComboBoxLCertificate2);
  StringGridKSeFColId.Cells[0, 0] := 'Numer KSeF';
  StringGridKSeFColId.Cells[1, 0] := 'Kwota';
  StringGridKSeFColId.Cells[2, 0] := 'Waluta';
  StringGridKSeFColId.Cells[3, 0] := 'Opis';
end;

procedure TForm1.FormClose(Sender: TObject; var Action: TCloseAction);
var
  Ini: TIniFile;
begin
  if Assigned(KSeF) and (KSeF.RefreshToken <> '') and (KSeF.RefreshTokenValidUntil > Now) then
  begin
    try
      Ini := TIniFile.Create(Application.ExeName + '.ini');
      Ini.WriteString('RefreshToken', 'Token', KSeF.RefreshToken);
      Ini.WriteDateTime('RefreshToken', 'ValidUntil', KSeF.RefreshTokenValidUntil);
      if (KSeF.AccessToken <> '') and (KSeF.AccessTokenValidUntil > Now) then
      begin
        Ini.WriteString('AccessToken', 'Token', KSeF.AccessToken);
        Ini.WriteDateTime('AccessToken', 'ValidUntil', KSeF.AccessTokenValidUntil);
      end;
      Ini.Free;
    except
      on E: Exception do
        MessageDlg('Wyj¹tek przy zapisywaniu statusu sesji: ' + E.Message, mtError, [mbOK], 0);
    end;
  end
  else
    if FileExists(Application.ExeName + '.ini') then
      DeleteFile(Application.ExeName + '.ini');
  ButtonObjCleaClick(nil);
  if Assigned(BatchRequest) then
    BatchRequest.Free;
  if Assigned(BatchResponse) then
    BatchResponse.Free;
  if Assigned(ExportResponse) then
    ExportResponse.Free;
  if Assigned(CertCombos) then
    CertCombos.Free;
end;

procedure TForm1.ButtonSetupClick(Sender: TObject);
var
  I: Integer;
  Signer: TlgoCertificateSigner;
  MI: TMenuItem;
  Ini: TIniFile;
  D: TDateTime;
begin
  if not Assigned(Signers) then
    Signers := TObjectList.Create(True);
  for I := 0 to CheckListBoxSigners.Count - 1 do
    if CheckListBoxSigners.Checked[I] then
    begin
      if SameText(CheckListBoxSigners.Items[I], 'TlgPKCS11CertificateSigner') then
      {try
        Signer := TlgoPKCS11CertificateSigner.Create(CheckListBoxSigners.Items[I]);
        TlgoPKCS11CertificateSigner(Signer).LoadLibrary(FileNameEditLibPKCS11.FileName);
        TabSheetPKCS11.TabVisible := True;
        PKCS11Signer := TlgPKCS11CertificateSigner(Signer);
      except
        on E: Exception do
        begin
          MessageDlg('B³¹d podczas ³adowania biblioteki PKCS11: ' + LineEnding + E.Message,
            mtError, [mbOK], 0);
          Signer.Free;
          Signer := nil;
        end;
      end}
      else
        Signer := TlgoCertificateSigner.Create(CheckListBoxSigners.Items[I]);

      if Signer <> nil then
      begin
        Signers.Add(Signer);
        Debug('Za³adowano klasê podpisu: ' + Signer.ClassName);
        MI := TMenuItem.Create(PopupMenuSigners);
        MI.Caption := Signer.ObjClassName;
        MI.OnClick := PopupMenuSignerClick;
        MI.Tag := PtrInt(Signer);
        PopupMenuSigners.Items.Add(MI);
      end;
    end;

  if CheckBoxWczytajCertyfikaty.Checked then
    ReloadCerificates;

  TabSheetCert.TabVisible := True;
  TabSheetSetup.Enabled := False;

  if ComboBoxHTTPCli.ItemIndex >= 0 then
    HTTPClient := TlgoHTTPClient.Create(ComboBoxHTTPCli.Text);

  XAdES := TlgoXAdES.Create;
  if ComboBoxSHA256.ItemIndex >= 0 then
    XAdES.SHA256HashClass := ComboBoxSHA256.Text;
  if ComboBoxBase64.ItemIndex >= 0 then
    XAdES.Base64EncoderClass := ComboBoxBase64.Text;
  XAdES.SignType := shtSHA256;

  KSeF := TlgoKSeF2.Create;
  KSeF.XAdES := XAdES;
  KSeF.HTTPClient := HTTPClient;
  if ComboBoxBase64.ItemIndex >= 0 then
    KSeF.Base64EncoderClass := ComboBoxBase64.Text;
  if ComboBoxSHA256.ItemIndex >= 0 then
    KSeF.SHA256HashClass := ComboBoxSHA256.Text;
  if ComboBoxRSAEnc.ItemIndex >= 0 then
    KSeF.RSAPublicKeyClass := ComboBoxRSAEnc.Text;
  if ComboBoxAES256.ItemIndex >= 0 then
    KSeF.AES256EncryptClass := ComboBoxAES256.Text;
  if ComboBoxRandGen.ItemIndex >= 0 then
    KSeF.RandomGeneratorClass := ComboBoxRandGen.Text;
  KSeF.AutoRefreshToken := CheckBoxKSeFAutoRefresh.Checked;
  KSeF.UseProblemDetails := CheckBoxKSeFProblem.Checked;

  TabSheetKSeF2Auth.TabVisible := True;
  TabSheetKSeF2TestData.TabVisible := True;
  TabSheetKSeF2PublicKeys.TabVisible := True;
  TabSheetKSeF2VerLinks.TabVisible := True;

  TabSheetSetup.Enabled := False;

  if FileExists(Application.ExeName + '.ini') then
  begin
    try
      Ini := TIniFile.Create(Application.ExeName + '.ini');
      EditKSeFARefreshToken.Text := Ini.ReadString('RefreshToken', 'Token', '');
      D := Ini.ReadDateTime('RefreshToken', 'ValidUntil', 0);
      if D > 0 then
        DateTimePickerKSeFARefreshTokenValidUntil.DateTime := D;
      EditKSeFAAccessToken.Text := Ini.ReadString('AccessToken', 'Token', '');
      D := Ini.ReadDateTime('AccessToken', 'ValidUntil', 0);
      if D > 0 then
        DateTimePickerKSeFAAccessTokenValidUntil.DateTime := D;
      Ini.Free;
    except
    end;
  end;

  for I := 0 to lgplDriverCount(LGP_CLSTYPE_RSA_ENC) - 1 do
  begin
    MI := TMenuItem.Create(PopupMenuKeys);
    MI.Caption := lgplDriverName(LGP_CLSTYPE_RSA_ENC, I);
    MI.OnClick := PopupMenuKeysClick;
    PopupMenuKeys.Items.Add(MI);
  end;

end;

procedure TForm1.PopupMenuSignerClick(Sender: TObject);
begin
  case PopupSignerMode of
    mUISelect: CertUISelect(TlgoCertificateSigner(TMenuItem(Sender).Tag));
    mLoad: CertLoadFromFile(TlgoCertificateSigner(TMenuItem(Sender).Tag));
  end;
end;

procedure TForm1.CertUISelect(ASigner: TlgoCertificateSigner);
var
  Cert: TlgoCertificate;
begin
  Debug('Wybierz certyfikat', True);
  Cert := ASigner.UISelect;
  if Assigned(Cert) then
  begin
    DebugCert(Cert);
    {$IFDEF WINDOWS}
    if Cert is TlgCNGCertificate then
      TlgCNGCertificate(Cert).ShowCertificateInfo(Self.Handle);
    {$ENDIF}
    Cert.Free;
  end
  else
    Debug('Anulowano');
end;

procedure TForm1.CertLoadFromFile(ASigner: TlgoCertificateSigner);
var
  CertFileName, PrivKeyFileName, Password: String;
  CertFormat, KeyFormat: TlgoEncodingType;
  CertStream: TFileStream;
  PrivKeyStream: TFileStream;
  Cert: TlgoCertificate;
begin
  CertStream := nil;
  PrivKeyStream := nil;
  CertFormat := letPEM;
  KeyFormat := letPEM;
  CertFileName := '';
  PrivKeyFileName := '';
  Password := '';
  if TFormCertLoad.Execute(CertFileName, PrivKeyFileName, Password, CertFormat, KeyFormat) then
  begin
    try
      CertStream := TFileStream.Create(CertFileName, fmOpenRead);
      if PrivKeyFileName <> '' then
        PrivKeyStream := TFileStream.Create(PrivKeyFileName, fmOpenRead);
      Cert := ASigner.LoadFromStream(CertStream, CertFormat, PrivKeyStream, KeyFormat, Password);
      if not Assigned(Certificates) then
        Certificates := TObjectList.Create(True);
      Certificates.Add(Cert);
      ListCertificates;
    finally
      if CertStream <> nil then
        CertStream.Free;
      if PrivKeyStream <> nil then
        PrivKeyStream.Free;
    end;
  end;
end;

procedure TForm1.SetKSeFPagesVisible(AValue: Boolean);
begin
  TabSheetKSeFInteractive.TabVisible := AValue;
  TabSheetKSeFBatch.TabVisible := AValue;
  TabSheetKSeFStatus.TabVisible := AValue;
  TabSheetKSeFUpo.TabVisible := AValue;
  TabSheetKSeFDownload.TabVisible := AValue;
  TabSheetKSeFToken.TabVisible := AValue;
  TabSheetKSeFColId.TabVisible := AValue;
  TabSheetKSeF2InternalIds.TabVisible := AValue;
  TabSheetKSeFLimit.TabVisible := AValue;
end;

procedure TForm1.PopupMenuKeysClick(Sender: TObject);
var
  FileStream: TFileStream;
begin
  FileStream := nil;
  if OpenDialogKey.Execute then
  begin
    try
      FileStream := TFileStream.Create(OpenDialogKey.FileName, fmOpenRead);
      {if PopupMenuKeys.PopupComponent = ButtonKSeFLoadKeyToken then
        KSeF.RSATokenEncKey[TlgKSeFGateType(ComboBoxKSeFPKCertBramka.ItemIndex)] := TlgRSAPublicKeyClass(TMenuItem(Sender).Tag).Create(KSeF, FileStream, letDER)
      else if PopupMenuKeys.PopupComponent = ButtonKSeFLoadKeyKeyEx then
        KSeF.RSASymmetricKeyEncKey[TlgKSeFGateType(ComboBoxKSeFPKCertBramka.ItemIndex)] := TlgRSAPublicKeyClass(TMenuItem(Sender).Tag).Create(KSeF, FileStream, letDER);}
    finally
      if Assigned(FileStream) then
        FileStream.Free;
    end;
  end;
end;

procedure TForm1.ObliczHashPliku(AHashEdit: TEdit);
var
  Hash: TlgoHash;
  FS: TFileStream;
begin
  Hash := nil;
  FS := nil;
  if OpenDialogXML.Execute then
  begin
    FS := TFileStream.Create(OpenDialogXML.FileName, fmOpenRead);
    try
      Hash := TlgoHash.Create(KSeF.SHA256HashClass);
      AHashEdit.Text := Hash.HashStream(FS, $10000, KSeF.Base64EncoderClass);
    finally
      if Assigned(Hash) then
        Hash.Free;
      if Assigned(FS) then
        FS.Free;
    end;
  end;
end;

procedure TForm1.UstawRegulyIP;
begin
  if MemoIp4Address.Text <> '' then
    KSeF.Ip4Address := MemoIp4Address.Text;
  if MemoIp4Range.Text <> '' then
    KSeF.Ip4Range := MemoIp4Range.Text;
  if MemoIp4Mask.Text <> '' then
    KSeF.Ip4Mask := MemoIp4Mask.Text;
end;

procedure TForm1.KSeFRequestPartStream(Sender: TObject;
  APartNumber: Integer; var APartStream: TStream);
begin
  if Assigned(CurrentPartStream) then
  begin
    Debug('Zamykanie strumienia czêœci.');
    FreeAndNil(CurrentPartStream);
  end;
  if APartNumber < StringGridKSeFBEncOutFiles.RowCount then
  begin
    APartStream := TFileStream.Create(StringGridKSeFBEncOutFiles.Cells[0, APartNumber], fmCreate);
    CurrentPartStream := APartStream;
    Debug('Otwieranie strumienia czêœci dla pliku: ' + StringGridKSeFBEncOutFiles.Cells[0, APartNumber]);
  end;
end;

procedure TForm1.Debug(ATekst: String; ALinia: Boolean);
begin
  if ALinia then
    MemoLog.Lines.Add('-------------------------------');
  MemoLog.Lines.Add(ATekst);
end;

procedure TForm1.Debug(ATekst: String; ADane: array of const);
begin
  MemoLog.Lines.Add(Format(ATekst, ADane));
end;

function CertificateKeyUsageToStr(AValue: TlgoCertificateKeyUsage): String;
const
  STRS: array[TlgoCertificateKeyUsageType] of String = ('ckuDigitalSignature',
    'ckuNonRepudiation', 'ckuKeyEncipherment', 'ckuDataEncipherment',
    'ckuKeyAgreement', 'ckuKeyCertSign', 'ckuCRLSign', 'ckuEncipherOnly',
    'ckuDecipherOnly');
var
  I: TlgoCertificateKeyUsageType;
begin
  Result := '';
  for I := Low(TlgoCertificateKeyUsageType) to High(TlgoCertificateKeyUsageType) do
    if I in AValue then
    begin
      if Result <> '' then
        Result := Result + ',';
      Result := Result + STRS[I];
    end;
end;

procedure TForm1.DebugCert(ACertyfikat: TlgoCertificate);
begin
  MemoLog.Lines.Add('Certyfikat (' + ACertyfikat.ClassName + ')');
  MemoLog.Lines.Add('  Nr seryjny: ' + ACertyfikat.SerialNoDec + ' (' + ACertyfikat.SerialNoHex + ')');
  MemoLog.Lines.Add('  Nazwa: ' + ACertyfikat.DisplayName);
  MemoLog.Lines.Add('  Wa¿ny od ' + DateTimeToStr(ACertyfikat.ValidFrom) + ' do ' + DateTimeToStr(ACertyfikat.ValidTo));
  MemoLog.Lines.Add('  Podmiot: ' + ACertyfikat.Subject);
  MemoLog.Lines.Add('  Wydawca: ' + ACertyfikat.Issuer);
  MemoLog.Lines.Add('  Rodzaj podpisu: ' + ACertyfikat.Signature);
  MemoLog.Lines.Add('  U¿ycie: ' + CertificateKeyUsageToStr(ACertyfikat.KeyUsage));
  MemoLog.Lines.Add('  Algorytm klucza publicznego: ' + ACertyfikat.PublicKeyAlgorithm);
end;

procedure TForm1.ReloadCerificates;
var
  Certs: TlgoCertificates;
  I, J: Integer;
begin
  if Assigned(Certificates) then
    Certificates.Clear
  else
    Certificates := TObjectList.Create(True);
  for I := 0 to Signers.Count - 1 do
  begin
    Certs := TlgoCertificateSigner(Signers[I]).List;
    for J := 0 to Certs.Count - 1 do
      Certificates.Add(Certs[J]);
    Certs.OwnObjects := False;
    Certs.Free;
  end;
  ListCertificates;
end;

procedure TForm1.ListCertificates;
var
  LI: TListItem;
  S: String;
  I, J: Integer;
begin
  ListViewCert.Clear;
  ComboBoxPKCS11Cert.Clear;
  for I := 0 to CertCombos.Count - 1 do
    TComboBox(CertCombos[I]).Clear;
  for I := 0 to Certificates.Count - 1 do
    with TlgoCertificate(Certificates[I]) do
    begin
      LI := ListViewCert.Items.Add;
      LI.Caption := IntToStr(I);
      LI.SubItems.Add(ClassName);
      LI.SubItems.Add(DisplayName);
      LI.SubItems.Add(DateToStr(ValidFrom));
      LI.SubItems.Add(DateToStr(ValidTo));
      LI.SubItems.Add(SerialNoDec);
      LI.SubItems.Add(Issuer);
      LI.SubItems.Add(Subject);
      LI.SubItems.Add(CertificateKeyUsageToStr(KeyUsage));

      S := DisplayName + ' (' + DateToStr(ValidFrom) + ' - ' + DateToStr(ValidTo) + ') [' + ClassName + ']';
      for J := 0 to CertCombos.Count - 1 do
        TComboBox(CertCombos[J]).Items.AddObject(S, Certificates[I]);
      {if Cert is TlgPKCS11Certificate then
        ComboBoxPKCS11Cert.Items.AddObject(S, Cert);}

      DebugCert(TlgoCertificate(Certificates[I]));
    end;
end;

procedure TForm1.ButtonShowCertClick(Sender: TObject);
begin
  Debug('Pokaz info o certyfikacie', True);
  (*
  {.$IFDEF WINDOWS}
  if (ListViewCert.ItemIndex >= 0) then
  begin
    DebugCert(Certificates[ListViewCert.ItemIndex]);
    if (Certificates[ListViewCert.ItemIndex] is TlgCNGCertificate) then
      TlgCNGCertificate(Certificates[ListViewCert.ItemIndex]).ShowCertificateInfo(Self.Handle)
    {else if (Certificates[ListViewCert.ItemIndex] is TlgPKCS11Certificate) then
      TlgPKCS11Certificate(Certificates[ListViewCert.ItemIndex]).ShowCertificateInfo(Self.Handle)}
  end;
  {.$ENDIF}
  *)
end;

procedure TForm1.ButtonCertWybierzClick(Sender: TObject);
begin
  PopupSignerMode := mUISelect;
  PopupMenuSigners.PopupComponent := ButtonCertWybierz;
  PopupMenuSigners.PopUp(Mouse.CursorPos.X, Mouse.CursorPos.Y);
end;

procedure TForm1.ButtonCertReloadClick(Sender: TObject);
begin
  ReloadCerificates;
end;

procedure TForm1.ButtonCertLoadFromFileClick(Sender: TObject);
begin
  PopupSignerMode := mLoad;
  PopupMenuSigners.PopupComponent := ButtonCertWybierz;
  PopupMenuSigners.PopUp(Mouse.CursorPos.X, Mouse.CursorPos.Y);
end;

procedure TForm1.ButtonKSeFASessionSetClick(Sender: TObject);
var
  Response: TKSeF2AuthenticationTokenRefreshResponse;
begin
  if (DateTimePickerKSeFARefreshTokenValidUntil.DateTime > 0) and
    (DateTimePickerKSeFARefreshTokenValidUntil.DateTime > Now) then
  begin
    KSeF.GateType := TlgoKSeFGateType(ComboBoxKSeFABramka.ItemIndex);
    KSeF.IdentifierType := TlgoKSeFIdentifierType(ComboBoxKSeFAIdentifierType.ItemIndex);
    KSeF.RefreshToken := EditKSeFARefreshToken.Text;
    KSeF.RefreshTokenValidUntil := DateTimePickerKSeFARefreshTokenValidUntil.DateTime;
    if ComboBoxACertificate.ItemIndex >= 0 then
    begin
      KSeF.AuthCertificate := TlgoCertificate(ComboBoxACertificate.Items.Objects[ComboBoxACertificate.ItemIndex]);
      KSeF.AuthCertificateSubject := TlgoKSeFCertificateAuthType(ComboBoxKSeFASubjectType.ItemIndex);
    end;
    KSeF.KsefToken := EditKSeFATokenKsef.Text;
    if (DateTimePickerKSeFAAccessTokenValidUntil.DateTime > 0) and
      (DateTimePickerKSeFAAccessTokenValidUntil.DateTime > Now) then
    begin
      KSeF.AccessToken := EditKSeFAAccessToken.Text;
      KSeF.AccessTokenValidUntil := DateTimePickerKSeFAAccessTokenValidUntil.DateTime;
    end
    else
      try
        Response := KSeF.AuthTokenRefresh;
        AddObject(Response);
        EditKSeFAAccessToken.Text := Response.AccessToken.Token;
        DateTimePickerKSeFAAccessTokenValidUntil.DateTime := Response.AccessToken.ValidUntil;
      except
        on E: Exception do
          DebugException(E);
      end;
    GroupBoxKSeFA1.Enabled := False;
    GroupBoxKSeFA2.Enabled := False;
    GroupBoxKSeFA3.Enabled := False;
    GroupBoxKSeFA4.Enabled := False;
    GroupBoxKSeFA5.Enabled := True;
    GroupBoxKSeFA6.Enabled := True;
    SetKSeFPagesVisible(True);
  end;
end;

function TForm1.GenerateFilter: TKSeF2InvoiceQueryFilters;
var
  I: TKSeF2InvoiceType;
  IT: TKSeF2InvoiceTypes;
begin
  IT := [];
  Result := TKSeF2InvoiceQueryFilters.Create(nil, '');
  with Result do
  begin
    SubjectType := TKSeF2InvoiceQuerySubjectType(ComboBoxKSeFDFSubjectType.ItemIndex);
    DateRange.DateType := TKSeF2InvoiceQueryDateType(ComboBoxKSeFDFDateType.ItemIndex);
    DateRange.From := DateTimePickerKSeFDFFrom.DateTime;
    if DateTimePickerKSeFDFTo.Checked then
      DateRange.To_ := DateTimePickerKSeFDFTo.DateTime;
    DateRange.RestrictToPermanentStorageHwmDate := CheckBoxKSeFDFRestrictToHwm.Checked;
    KsefNumber := EditKSeFDFKsefNumber.Text;
    InvoiceNumber := EditKSeFDFInvoiceNumber.Text;
    if (FloatSpinEditKSeFDFFrom.Value <> 0) or (FloatSpinEditKSeFDFTo.Value <> 0) then
    begin
      Amount := TKSeF2InvoiceQueryAmount.Create(Result, '');
      Amount.Type_ := TKSeF2AmountType(ComboBoxKSeFDFAmountType.ItemIndex);
      if FloatSpinEditKSeFDFFrom.Value <> 0 then
        Amount.From := FloatSpinEditKSeFDFFrom.Value;
      if FloatSpinEditKSeFDFTo.Value <> 0 then
        Amount.To_ := FloatSpinEditKSeFDFTo.Value;
    end;
    SellerNip := EditKSeFDFSellerNip.Text;
    if ComboBoxKSeFDFBuyerIdentifierType.ItemIndex > 0 then
    begin
      BuyerIdentifier := TKSeF2InvoiceQueryBuyerIdentifier.Create(Result, '');
      BuyerIdentifier.Type_ := TKSeF2BuyerIdentifierType(ComboBoxKSeFDFBuyerIdentifierType.ItemIndex - 1);
      BuyerIdentifier.Value := EditKSeFDFBuyerIdentifierValue.Text;
    end;
    if EditKSeFDFCurrencyCodes.Text <> '' then
      CurrencyCodes := EditKSeFDFCurrencyCodes.Text;
    if ComboBoxKSeFDFInvoicingMode.ItemIndex > 0 then
      InvoicingMode := TKSeF2InvoicingMode(ComboBoxKSeFDFInvoicingMode.ItemIndex - 1);
    IsSelfInvoicing := TKSeF2NullableBoolean(ComboBoxKSeFDFIsSelfInvoicing.ItemIndex);
    FormType := TKSeF2InvoiceQueryFormType(ComboBoxKSeFDFIsSelfInvoicing.ItemIndex);
    for I := Low(TKSeF2InvoiceType) to High(TKSeF2InvoiceType) do
      if CheckGroupKSeFDFInvoiceType.Checked[Ord(I)] then
        Include(IT, I);
    InvoiceTypes := IT;
    HasAttachment := TKSeF2NullableBoolean(ComboBoxKSeFDFHasAttachment.ItemIndex);
  end;
end;

procedure TForm1.AddObject(AObject: TObject);
begin
  if Assigned(AObject) then
    with ListViewObj.Items.Add do
    begin
      Caption := AObject.ClassName;
      Data := AObject;
    end;
end;

procedure TForm1.DebugException(AException: Exception);
var
  I: Integer;
begin
  Debug('Wyj¹tek: ' + AException.ClassName);
  Debug(AException.Message);
  if AException is EKSeF2ExceptionResponseBase then
    with EKSeF2ExceptionResponseBase(AException) do
    begin
      Debug('  ResponseCode: %d', [ResponseCode]);
      Debug('  RawData: ' + RawData);
    end;
  if AException is EKSeF2ExceptionResponse then
    with EKSeF2ExceptionResponse(AException) do
    begin
      Debug('  ServiceCtx: ' + ServiceCtx);
      Debug('  ServiceCode: ' + ServiceCode);
      Debug('  ServiceName: ' + ServiceName);
      Debug('  Timestamp: ' + DateTimeToStr(Timestamp));
      Debug('  ReferenceNumber: ' + ReferenceNumber);
      Debug('  ExceptionDetailList:');
      for I := 0 to Length(ExceptionDetailList) - 1 do
      begin
        Debug('  [');
        Debug('    ExceptionCode: %d', [ExceptionDetailList[I].ExceptionCode]);
        Debug('    ExceptionDescription: ' + ExceptionDetailList[I].ExceptionDescription);
        Debug('    Details: ' + ExceptionDetailList[I].ExceptionDetails);
        Debug('  ]');
      end;
    end;
  if AException is EKSeF2TooManyRequests then
    with EKSeF2TooManyRequests(AException) do
      Debug('  RetryAfter: ' + IntToStr(RetryAfter));
  if AException is EKSeF2ProblemDetails then
    with EKSeF2ProblemDetails(AException) do
    begin
      Debug('  Title: ' + Title);
      Debug('  Status: ' + IntToStr(Status));
      Debug('  Detail: ' + Detail);
      Debug('  Instance: ' + Instance);
      Debug('  TraceId: ' + TraceId);
      Debug('  Timestamp: ' + DateTimeToStr(Timestamp));
    end;
  if AException is EKSeF2BadRequest then
    with EKSeF2BadRequest(AException) do
    begin
      Debug('  Errors: ');
      for I := 0 to Length(Errors) - 1 do
      begin
        Debug('  [');
        Debug('    ExceptionCode: %d', [Errors[I].ExceptionCode]);
        Debug('    ExceptionDescription: ' + Errors[I].ExceptionDescription);
        Debug('    Details: ' + Errors[I].ExceptionDetails);
        Debug('  ]');
      end;
    end;
  if AException is EKSeF2Forbidden then
    with EKSeF2Forbidden(AException) do
    begin
      Debug('  ReasonCode: ' + ReasonCode);
      Debug('  Security: ');
      for I := 0 to Length(Security) - 1 do
        Debug('    ' + Security[I].Key + ': ' + Security[I].Value);
    end;
  if AException is EKSeF2TooManyRequestsProblem then
    with EKSeF2TooManyRequestsProblem(AException) do
      Debug('  RetryAfter: ' + IntToStr(RetryAfter));
end;

procedure TForm1.ButtonKSeFAXAdESClick(Sender: TObject);
var
  Response: TKSeF2AuthenticationInitResponse;
begin
  Debug('Uwierzytelnienie z wykorzystaniem podpisu XAdES', True);
  KSeF.GateType := TlgoKSeFGateType(ComboBoxKSeFABramka.ItemIndex);
  KSeF.Identifier := EditKSeFAIdentifier.Text;
  KSeF.IdentifierType := TlgoKSeFIdentifierType(ComboBoxKSeFAIdentifierType.ItemIndex);
  KSeF.AuthCertificate := TlgoCertificate(ComboBoxACertificate.Items.Objects[ComboBoxACertificate.ItemIndex]);
  KSeF.AuthCertificateSubject := TlgoKSeFCertificateAuthType(ComboBoxKSeFASubjectType.ItemIndex);
  UstawRegulyIP;
  try
    Response := KSeF.AuthXadesSignature;
    Debug('OdpowiedŸ: ' + Response.RawResponse);
    Debug('  ReferenceNumber:' + Response.ReferenceNumber);
    Debug('  AuthenticationToken.Token:' + Response.AuthenticationToken.Token);
    Debug('  AuthenticationToken.ValidUntil:' + DateTimeToStr(Response.AuthenticationToken.ValidUntil));
    GroupBoxKSeFA1.Enabled := False;
    GroupBoxKSeFA2.Enabled := False;
    GroupBoxKSeFA3.Enabled := False;
    GroupBoxKSeFA4.Enabled := False;
    GroupBoxKSeFA5.Enabled := True;
    GroupBoxKSeFA6.Enabled := True;
    AddObject(Response);
  except
    on E: Exception do
      DebugException(E);
  end;
end;

procedure TForm1.ButtonKSeFAXAdESSaveClick(Sender: TObject);
var
  FS: TFileStream;
  AuthStructure: UTF8String;
begin
  FS := nil;
  Debug('Generowanie struktury Auth dla zewnêtrznego podpisu XAdES', True);
  KSeF.GateType := TlgoKSeFGateType(ComboBoxKSeFABramka.ItemIndex);
  KSeF.Identifier := EditKSeFAIdentifier.Text;
  KSeF.IdentifierType := TlgoKSeFIdentifierType(ComboBoxKSeFAIdentifierType.ItemIndex);
  KSeF.AuthCertificateSubject := TlgoKSeFCertificateAuthType(ComboBoxKSeFASubjectTypeExt.ItemIndex);
  UstawRegulyIP;
  try
    try
      AuthStructure := '<?xml version="1.0" encoding="UTF-8"?>' + #13#10 +
        KSeF.AuthXadesSignatureGenerate;
      Debug('Struktura: ' + AuthStructure);
      Debug('Zapisywanie do pliku: ' + FileNameEditKSeFAOutXades.Text);
      FS := TFileStream.Create(FileNameEditKSeFAOutXades.Text, fmCreate);
      FS.Write(AuthStructure[1], Length(AuthStructure));
      Debug('Zapisano');
    except
      on E: Exception do
        DebugException(E);
    end;
  finally
    if Assigned(FS) then
      FS.Free;
  end;
end;

procedure TForm1.ButtonKSeFAXAdESExtClick(Sender: TObject);
var
  SignedAuthStructure: String;
  FS: TFileStream;
  Response: TKSeF2AuthenticationInitResponse;
begin
  FS := nil;
  Debug('Uwierzytelnienie z wykorzystaniem zewnêtrznego podpisu XAdES', True);
  try
    try
      Debug('Wczytywanie z pliku: ' + FileNameEditKSeFAInXades.Text);
      FS := TFileStream.Create(FileNameEditKSeFAInXades.Text, fmOpenRead);
      SetLength(SignedAuthStructure, FS.Size);
      FS.Read(SignedAuthStructure[1], FS.Size);
      Debug('Struktura: ' + SignedAuthStructure);
      Response := KSeF.AuthXadesSignature(SignedAuthStructure);
      Debug('OdpowiedŸ: ' + Response.RawResponse);
      Debug('  ReferenceNumber:' + Response.ReferenceNumber);
      Debug('  AuthenticationToken.Token:' + Response.AuthenticationToken.Token);
      Debug('  AuthenticationToken.ValidUntil:' + DateTimeToStr(Response.AuthenticationToken.ValidUntil));
      GroupBoxKSeFA1.Enabled := False;
      GroupBoxKSeFA2.Enabled := False;
      GroupBoxKSeFA3.Enabled := False;
      GroupBoxKSeFA4.Enabled := False;
      GroupBoxKSeFA5.Enabled := True;
      GroupBoxKSeFA6.Enabled := True;
      AddObject(Response);
    except
      on E: Exception do
        DebugException(E);
    end;
  finally
    if Assigned(FS) then
      FS.Free;
  end;
end;

procedure TForm1.ButtonKSeFATokenKsefClick(Sender: TObject);
var
  Response: TKSeF2AuthenticationInitResponse;
begin
  Debug('Uwierzytelnienie z wykorzystaniem tokena KSeF', True);
  KSeF.GateType := TlgoKSeFGateType(ComboBoxKSeFABramka.ItemIndex);
  KSeF.Identifier := EditKSeFAIdentifier.Text;
  KSeF.IdentifierType := TlgoKSeFIdentifierType(ComboBoxKSeFAIdentifierType.ItemIndex);
  KSeF.KsefToken := EditKSeFATokenKsef.Text;
  UstawRegulyIP;
  try
    Response := KSeF.AuthKsefToken;
    Debug('OdpowiedŸ: ' + Response.RawResponse);
    Debug('  ReferenceNumber:' + Response.ReferenceNumber);
    Debug('  AuthenticationToken.Token:' + Response.AuthenticationToken.Token);
    Debug('  AuthenticationToken.ValidUntil:' + DateTimeToStr(Response.AuthenticationToken.ValidUntil));
    GroupBoxKSeFA1.Enabled := False;
    GroupBoxKSeFA2.Enabled := False;
    GroupBoxKSeFA3.Enabled := False;
    GroupBoxKSeFA4.Enabled := False;
    GroupBoxKSeFA5.Enabled := True;
    GroupBoxKSeFA6.Enabled := True;
    AddObject(Response);
  except
    on E: Exception do
      DebugException(E);
  end;
end;

procedure TForm1.ButtonKSeFAStatusClick(Sender: TObject);
var
  Response: TKSeF2AuthenticationOperationStatusResponse;
begin
  Debug('Pobranie statusu uwierzytelniania', True);
  try
    Response := KSeF.AuthStatus;
    Debug('OdpowiedŸ: ' + Response.RawResponse);
    Debug('  StartDate: ' + DateTimeToStr(Response.StartDate));
    Debug('  AuthenticationMethod: ' + Response.AuthenticationMethod);
    Debug('  Status.Code: ' + IntToStr(Response.Status.Code));
    Debug('  Status.Description: ' + Response.Status.Description);
    Debug('  IsTokenRedeemed: ' + BoolToStr(Response.IsTokenRedeemed));
    Debug('  LastTokenRefreshDate: ' + DateTimeToStr(Response.LastTokenRefreshDate));
    Debug('  RefreshTokenValidUntil: ' + DateTimeToStr(Response.RefreshTokenValidUntil));
    if Response.Status.Code >= 400 then
    begin
      GroupBoxKSeFA1.Enabled := True;
      GroupBoxKSeFA2.Enabled := True;
      GroupBoxKSeFA3.Enabled := True;
      GroupBoxKSeFA4.Enabled := True;
      GroupBoxKSeFA5.Enabled := False;
      GroupBoxKSeFA6.Enabled := False;
    end;
    AddObject(Response);
  except
    on E: Exception do
      DebugException(E);
  end;
end;

procedure TForm1.ButtonKSeFATokenRedemClick(Sender: TObject);
var
  Response: TKSeF2AuthenticationTokensResponse;
begin
  Debug('Pobranie tokenów dostêpowych', True);
  try
    Response := KSeF.AuthTokenRedem;
    Debug('OdpowiedŸ: ' + Response.RawResponse);
    Debug('  AccessToken.Token: ' + Response.AccessToken.Token);
    Debug('  AccessToken.ValidUntil: ' + DateTimeToStr(Response.AccessToken.ValidUntil));
    Debug('  RefreshToken.Token: ' + Response.RefreshToken.Token);
    Debug('  RefreshToken.ValidUntil: ' + DateTimeToStr(Response.RefreshToken.ValidUntil));

    EditKSeFAAccessToken.Text := Response.AccessToken.Token;
    DateTimePickerKSeFAAccessTokenValidUntil.DateTime := Response.AccessToken.ValidUntil;
    EditKSeFARefreshToken.Text := Response.RefreshToken.Token;
    DateTimePickerKSeFARefreshTokenValidUntil.DateTime := Response.RefreshToken.ValidUntil;
    SetKSeFPagesVisible(True);

    AddObject(Response);
  except
    on E: Exception do
      DebugException(E);
  end;
end;

procedure TForm1.ButtonKSeFATokenRefreshClick(Sender: TObject);
var
  Response: TKSeF2AuthenticationTokenRefreshResponse;
begin
  Debug('Pobranie tokenów dostêpowych', True);
  try
    Response := KSeF.AuthTokenRefresh;
    Debug('OdpowiedŸ: ' + Response.RawResponse);
    Debug('  AccessToken.Token: ' + Response.AccessToken.Token);
    Debug('  AccessToken.ValidUntil: ' + DateTimeToStr(Response.AccessToken.ValidUntil));
    EditKSeFAAccessToken.Text := Response.AccessToken.Token;
    DateTimePickerKSeFAAccessTokenValidUntil.DateTime := Response.AccessToken.ValidUntil;
    AddObject(Response);
  except
    on E: Exception do
      DebugException(E);
  end;
end;

procedure TForm1.ButtonKSeFASessionsClick(Sender: TObject);
var
  Response: TKSeF2AuthenticationListResponse;
begin
  Debug('Pobranie listy aktywnych sesji', True);
  try
    Response := KSeF.AuthSessions;
    Debug('OdpowiedŸ: ' + Response.RawResponse);
    Debug('  Items.Count: ' + IntToStr(Response.Items.Count));
    AddObject(Response);
  except
    on E: Exception do
      DebugException(E);
  end;
end;

procedure TForm1.ButtonKSeFASessionTermCurClick(Sender: TObject);
begin
  Debug('Uniewa¿nienie aktualnej sesji uwierzytelnienia', True);
  try
    KSeF.AuthSessionTerminateCurrent;
    GroupBoxKSeFA1.Enabled := True;
    GroupBoxKSeFA2.Enabled := True;
    GroupBoxKSeFA3.Enabled := True;
    GroupBoxKSeFA4.Enabled := True;
    GroupBoxKSeFA5.Enabled := False;
    GroupBoxKSeFA6.Enabled := False;
    SetKSeFPagesVisible(False);
  except
    on E: Exception do
      DebugException(E);
  end;
end;

procedure TForm1.ButtonKSeFASessionTermClick(Sender: TObject);
begin
  Debug('Uniewa¿nienie sesji uwierzytelnienia', True);
  try
    KSeF.AuthSessionTerminate(EditKSeFASessionRefNo.Text);
    if EditKSeFASessionRefNo.Text = KSeF.AuthenticationRefNo then
    begin
      GroupBoxKSeFA1.Enabled := True;
      GroupBoxKSeFA2.Enabled := True;
      GroupBoxKSeFA3.Enabled := True;
      GroupBoxKSeFA4.Enabled := True;
      GroupBoxKSeFA5.Enabled := False;
      GroupBoxKSeFA6.Enabled := False;
      SetKSeFPagesVisible(False);
    end;
  except
    on E: Exception do
      DebugException(E);
  end;
end;

procedure TForm1.ButtonKSeFIOpenClick(Sender: TObject);
var
  RefNo: String;
begin
  Debug('Otwarcie sesji interaktywnej', True);
  try
    KSeF.FormCode := TlgoKSeFFormCode(ComboBoxIFormCode.ItemIndex);
    KSeF.FormCodeSystemCode := EditKSeFIFormCodeSystemCode.Text;
    KSeF.FormCodeSchemaVersion := EditKSeFIFormCodeSchemaVersion.Text;
    KSeF.FormCodeValue := EditKSeFIFormCodeValue.Text;
    RefNo := KSeF.InteractiveOpenSimple;
    Debug('Sesja otwarta, nr rf: ' + RefNo);
  except
    on E: Exception do
      DebugException(E);
  end;
end;

procedure TForm1.ButtonKSeFISendClick(Sender: TObject);
var
  RefNo: String;
  InvoiceFileStream: TFileStream;
begin
  InvoiceFileStream := nil;
  Debug('Wys³anie faktury', True);
  try
    try
      InvoiceFileStream := TFileStream.Create(FileNameEditKSeFIDoc.Text, fmOpenRead);
      RefNo := KSeF.InteractiveSend(InvoiceFileStream, CheckBoxKSeFIOffline.Checked, EditKSeFIHashOfCorrectedInvoice.Text);
      Debug('Wys³ano fakturê, nr ref: ' + RefNo);
    except
      on E: Exception do
        DebugException(E);
    end;
  finally
    if Assigned(InvoiceFileStream) then
      InvoiceFileStream.Free;
  end;
end;

procedure TForm1.ButtonKSeFICloseClick(Sender: TObject);
begin
  Debug('Zamkniêcie sesji interaktywnej', True);
  try
    KSeF.InteractiveClose;
    Debug('Sesja zosta³a zamkniêta');
  except
    on E: Exception do
      DebugException(E);
  end;
end;

procedure TForm1.ButtonObjShowClick(Sender: TObject);
begin
  if (ListViewObj.ItemFocused <> nil) and (ListViewObj.ItemFocused.Data <> nil) then
    Unit2.ShowObject(TKSeF2Object(ListViewObj.ItemFocused.Data));
end;

procedure TForm1.ButtonObjCleaClick(Sender: TObject);
begin
  with ListViewObj do
  begin
    //BeginUpdate;
    while Items.Count > 0 do
    begin
      if (Items[0].Data <> nil) and (Items[0].Data <> Pointer(BatchRequest)) and
        (Items[0].Data <> Pointer(BatchResponse)) and (Items[0].Data <> Pointer(ExportResponse)) then
        TObject(Items[0].Data).Free;
      Items[0].Free;
    end;
    //EndUpdate;
  end;
end;

procedure TForm1.ButtonObjCountClick(Sender: TObject);
begin
  {$IFDEF LGP_DEBUG_OBJ}
  Debug('Liczba obiektów KSeF: ' + IntToStr(ObjList.Count), True);
  {$ENDIF}
end;

procedure TForm1.ListViewObjDblClick(Sender: TObject);
begin
  ButtonObjShowClick(nil);
end;

procedure TForm1.ButtonFileNameEditKSeFBZIPInClick(Sender: TObject);
var
  PackageCount: Integer;
  PartSize: Integer;
  I: Integer;
  FS: TFileStream;
begin
  OpenDialog1.FileName := FileNameEditKSeFBZIPIn.Text;
  if not OpenDialog1.Execute then
    Exit;
  FileNameEditKSeFBZIPIn.Text := OpenDialog1.FileName;
  if SpinEditKSeFBPartSize.Value = 0 then
    PartSize := KSEF2_MAX_PART_SIZE
  else
    PartSize := SpinEditKSeFBPartSize.Value;
  FS := TFileStream.Create(OpenDialog1.FileName, fmOpenRead);
  I := FS.Size;
  FS.Free;
  PackageCount := (I + Pred(PartSize)) div PartSize;
  StringGridKSeFBEncOutFiles.RowCount := PackageCount + 1;
  for I := 1 to PackageCount do
    StringGridKSeFBEncOutFiles.Cells[0, I] := OpenDialog1.FileName + '.part' + IntToStr(I) + '.aes';
end;

procedure TForm1.ButtonKSeFBPrepareClick(Sender: TObject);
var
  ZipInStream: TFileStream;
begin
  ZipInStream := nil;
  if Assigned(BatchRequest) and (ListViewObj.FindData(0, BatchRequest, True, True) = nil) then
    FreeAndNil(BatchRequest)
  else
    BatchRequest := nil;
  Debug('Przygotowanie paczki faktur', True);
  try
    try
      ZipInStream := TFileStream.Create(FileNameEditKSeFBZIPIn.Text, fmOpenRead);
      KSeF.FormCode := TlgoKSeFFormCode(ComboBoxIFormCode.ItemIndex);
      KSeF.FormCodeSystemCode := EditKSeFIFormCodeSystemCode.Text;
      KSeF.FormCodeSchemaVersion := EditKSeFIFormCodeSchemaVersion.Text;
      KSeF.FormCodeValue := EditKSeFIFormCodeValue.Text;
      KSeF.BatchPartSize := SpinEditKSeFBPartSize.Value;
      KSeF.OnRequestPartStream := KSeFRequestPartStream;
      BatchRequest := KSeF.BatchPrepare(ZipInStream, nil, 0,
        TKSeF2CompressionType(ComboBoxKSeFBFormat.ItemIndex));
      Debug('Przygotowano paczkê do wys³ania.');
      Debug('Zawartoœæ: ' + BatchRequest.AsJSONString);
      AddObject(BatchRequest);
      GroupBoxKSeFB2.Enabled := True;
      SpinEditKSeFBPartNumber.MaxValue := BatchRequest.BatchFile.FileParts.Count;
    except
      on E: Exception do
        DebugException(E);
    end;
  finally
    if Assigned(ZipInStream) then
      ZipInStream.Free;
    if Assigned(CurrentPartStream) then
      CurrentPartStream.Free;
  end;
end;

procedure TForm1.ButtonKSeFBOpenClick(Sender: TObject);
begin
  if Assigned(BatchResponse) and (ListViewObj.FindData(0, BatchResponse, True, True) = nil) then
    FreeAndNil(BatchResponse)
  else
    BatchResponse := nil;
  Debug('Otwarcie sesji wsadowej dla przygotowanej paczki', True);
  try
    BatchResponse := KSeF.BatchOpen(BatchRequest);
    Debug('Sesja zosta³a otwarta, nr ref: ' + BatchResponse.ReferenceNumber);
    Debug('OdpowiedŸ: ' + BatchResponse.RawResponse);
    AddObject(BatchResponse);
    GroupBoxKSeFB3.Enabled := True;
    GroupBoxKSeFB4.Enabled := True;
  except
    on E: Exception do
      DebugException(E);
  end;
end;

procedure TForm1.ButtonKSeFBSendClick(Sender: TObject);
var
  FileStream: TFileStream;
  I: Integer;
  FromIdx, ToIdx: Integer;
begin
  FileStream := nil;
  Debug('Wysy³anie paczki faktur', True);
  if SpinEditKSeFBPartNumber.Value = 0 then
  begin
    FromIdx := 0;
    ToIdx := BatchResponse.PartUploadRequests.Count - 1;
  end
  else
  begin
    FromIdx := SpinEditKSeFBPartNumber.Value - 1;
    ToIdx := SpinEditKSeFBPartNumber.Value - 1;
  end;
  try
    try
      for I := FromIdx to ToIdx do
      begin
        FileStream := TFileStream.Create(StringGridKSeFBEncOutFiles.Cells[0, I + 1], fmOpenRead);
        KSeF.BatchSendPart(BatchResponse.PartUploadRequests[I], FileStream);
        Debug('Wys³ano czêœæ ' + IntToStr(I + 1));
        FreeAndNil(FileStream);
      end;
    except
      on E: Exception do
        DebugException(E);
    end;
  finally
    if Assigned(FileStream) then
      FileStream.Free;
  end;
end;

procedure TForm1.Button2Click(Sender: TObject);
begin
  Debug('Zamkniêcie sesji wsadowej', True);
  try
    KSeF.BatchClose;
    Debug('Sesja zosta³a zamkniêta.');
    GroupBoxKSeFB2.Enabled := False;
    GroupBoxKSeFB3.Enabled := False;
    GroupBoxKSeFB4.Enabled := False;
    if ListViewObj.FindData(0, BatchRequest, True, True) = nil then
      BatchRequest.Free;
    BatchRequest := nil;
    if ListViewObj.FindData(0, BatchResponse, True, True) = nil then
      BatchResponse.Free;
    BatchResponse := nil;
  except
    on E: Exception do
      DebugException(E);
  end;
end;

procedure TForm1.ButtonKSeFSessionsClick(Sender: TObject);
var
  Statuses: TKSeF2CommonSessionStatuses;
  Status: TKSeF2CommonSessionStatus;
  Response: TKSeF2SessionsQueryResponse;
  D1, D2, D3, D4, D5, D6: TDateTime;
begin
  Debug('Pobranie listy sesji', True);
  try
    if not DateTimePickerKSeFSCreatedFrom.Checked then
      D1 := 0
    else
      D2 := DateTimePickerKSeFSCreatedFrom.DateTime;
    if not DateTimePickerKSeFSCreatedTo.Checked then
      D2 := 0
    else
      D2 := DateTimePickerKSeFSCreatedTo.DateTime;
    if not DateTimePickerKSeFSClosedFrom.Checked then
      D3 := 0
    else
      D3 := DateTimePickerKSeFSClosedFrom.DateTime;
    if not DateTimePickerKSeFSClosedTo.Checked then
      D4 := 0
    else
      D4 := DateTimePickerKSeFSClosedTo.DateTime;
    if not DateTimePickerKSeFSModifiedFrom.Checked then
      D5 := 0
    else
      D5 := DateTimePickerKSeFSModifiedFrom.DateTime;
    if not DateTimePickerKSeFSModifiedTo.Checked then
      D6 := 0
    else
      D6 := DateTimePickerKSeFSModifiedTo.DateTime;
    Statuses := [];
    for Status := Low(TKSeF2CommonSessionStatus) to High(TKSeF2CommonSessionStatus) do
      if CheckGroupKSeFSSesionStatuses.Checked[Ord(Status)] then
        Include(Statuses, Status);
    Response := KSeF.StatusSessions(TKSeF2SessionType(ComboBoxKSeFSSessionType.ItemIndex),
      EditKSeFSContinuationToken.Text, SpinEditKSeFSPageSize1.Value, EditKSeFSReferenceNumber.Text,
      D1, D2, D3, D4, D5, D6, Statuses);
    Debug('Pobrano, liczba sesji: ' + IntToStr(Response.Sessions.Count));
    Debug('OdpowiedŸ: ' + Response.RawResponse);
    EditKSeFSContinuationToken.Text := Response.ContinuationToken;
    AddObject(Response);
  except
    on E: Exception do
      DebugException(E);
  end;
end;

procedure TForm1.ButtonKSeFSessionClick(Sender: TObject);
var
  Response: TKSeF2SessionStatusResponse;
begin
  Debug('Pobranie statusu sesji', True);
  try
    Response := KSeF.StatusSession(EditKSeFSReferenceNumber2.Text);
    Debug('Pobrano, status: ' + Response.Status.Description);
    Debug('OdpowiedŸ: ' + Response.RawResponse);
    AddObject(Response);
  except
    on E: Exception do
      DebugException(E);
  end;
end;

procedure TForm1.ButtonKSeFSessionsInvoiceClick(Sender: TObject);
var
  Response: TKSeF2SessionInvoicesResponse;
begin
  Debug('Pobranie statusu sesji', True);
  try
    Response := KSeF.StatusInvoices(EditKSeFSReferenceNumber1.Text,
      EditKSeFSContinuationToken1.Text, SpinEditKSeFS1PageSize1.Value);
    Debug('Pobrano, liczba faktur: ' + IntToStr(Response.Invoices.Count));
    Debug('OdpowiedŸ: ' + Response.RawResponse);
    EditKSeFSContinuationToken1.Text := Response.ContinuationToken;
    AddObject(Response);
  except
    on E: Exception do
      DebugException(E);
  end;
end;

procedure TForm1.ButtonKSeFSessionInvoiceClick(Sender: TObject);
var
  Response: TKSeF2SessionInvoiceStatusResponse;
begin
  Debug('Pobranie statusu faktury z sesji', True);
  try
    Response := KSeF.StatusSessionInvoice(EditKSeFSReferenceNumber3.Text,
      EditKSeFSInvoiceReferenceNumber.Text);
    Debug('Pobrano, status: ' + IntToStr(Response.Status.Code));
    Debug('Opis statusu: ' + Response.Status.Description);
    AddObject(Response);
  except
    on E: Exception do
      DebugException(E);
  end;
end;

procedure TForm1.ButtonKSeFSessionsInvoiceFailedClick(Sender: TObject);
var
  Response: TKSeF2SessionInvoicesResponse;
begin
  Debug('Pobranie niepoprawnie przetworzonych faktur sesji', True);
  try
    Response := KSeF.StatusInvoicesFailed(EditKSeFSReferenceNumber.Text,
      EditKSeFSContinuationToken2.Text, SpinEditKSeFS1PageSize1.Value);
    Debug('Pobrano, liczba faktur: ' + IntToStr(Response.Invoices.Count));
    Debug('OdpowiedŸ: ' + Response.RawResponse);
    EditKSeFSContinuationToken2.Text := Response.ContinuationToken;
    AddObject(Response);
  except
    on E: Exception do
      DebugException(E);
  end;
end;

procedure TForm1.ButtonFileNameEditKSeFUFileClick(Sender: TObject);
begin
  OpenDialog1.FileName := FileNameEditKSeFUFile.Text;
  if OpenDialog1.Execute then
    FileNameEditKSeFUFile.Text := OpenDialog1.FileName;
end;

procedure TForm1.ButtonFileNameEditKSeFUFile1Click(Sender: TObject);
begin
  OpenDialog1.FileName := FileNameEditKSeFUFile1.Text;
  if OpenDialog1.Execute then
    FileNameEditKSeFUFile1.Text := OpenDialog1.FileName;
end;

procedure TForm1.ButtonFileNameEditKSeFUFile2Click(Sender: TObject);
begin
  OpenDialog1.FileName := FileNameEditKSeFUFile2.Text;
  if OpenDialog1.Execute then
    FileNameEditKSeFUFile2.Text := OpenDialog1.FileName;
end;

procedure TForm1.ButtonKSeFUPobierzClick(Sender: TObject);
var
  FileStream: TFileStream;
  KomunikatWeryfikacji: UTF8String;
begin
  FileStream := nil;
  Debug('Pobranie UPO faktury z sesji na podstawie numeru KSeF', True);
  if not TlgoKSeF2Utils.IsKsefNumberValid(EditKSeFUKSefNumber.Text, KomunikatWeryfikacji) then
  begin
    Debug('Nr Ksef faktury jest nieprawid³owy: ' + KomunikatWeryfikacji);
    Exit;
  end;
  try
    try
      FileStream := TFileStream.Create(FileNameEditKSeFUFile.Text, fmCreate);
      KSeF.StatusUpoKsef(EditKSeFUReferenceNumber.Text, EditKSeFUKSefNumber.Text,
        FileStream);
      Debug('Pobrano UPO do pliku: ' + FileNameEditKSeFUFile.Text);
    except
      on E: Exception do
        DebugException(E);
    end;
  finally
    if Assigned(FileStream) then
      FileStream.Free;
  end;
end;

procedure TForm1.ButtonKSeFUPobierz1Click(Sender: TObject);
var
  FileStream: TFileStream;
begin
  FileStream := nil;
  Debug('Pobranie UPO faktury z sesji na podstawie numeru KSeF', True);
  try
    try
      FileStream := TFileStream.Create(FileNameEditKSeFUFile1.Text, fmCreate);
      KSeF.StatusUpoSessionInvoice(EditKSeFUReferenceNumber1.Text, EditKSeFUInvoiceReferenceNumber.Text,
        FileStream);
      Debug('Pobrano UPO do pliku: ' + FileNameEditKSeFUFile1.Text);
    except
      on E: Exception do
        DebugException(E);
    end;
  finally
    if Assigned(FileStream) then
      FileStream.Free;
  end;
end;

procedure TForm1.ButtonKSeFUPobierz2Click(Sender: TObject);
var
  FileStream: TFileStream;
begin
  FileStream := nil;
  Debug('Pobranie UPO faktury z sesji na podstawie numeru referencyjnego', True);
  try
    try
      FileStream := TFileStream.Create(FileNameEditKSeFUFile2.Text, fmCreate);
      KSeF.StatusUpoSession(EditKSeFUReferenceNumber2.Text, EditKSeFUUpoReferenceNumber2.Text,
        FileStream);
      Debug('Pobrano UPO do pliku: ' + FileNameEditKSeFUFile2.Text);
    except
      on E: Exception do
        DebugException(E);
    end;
  finally
    if Assigned(FileStream) then
      FileStream.Free;
  end;
end;

procedure TForm1.ButtonFileNameEditKSeFDOutFileClick(Sender: TObject);
begin
  OpenDialog1.FileName := FileNameEditKSeFDOutFile.Text;
  if OpenDialog1.Execute then
    FileNameEditKSeFDOutFile.Text := OpenDialog1.FileName;
end;

procedure TForm1.ButtonFileNameEditKSeFDEFileNameClick(Sender: TObject);
begin
  OpenDialog1.FileName := FileNameEditKSeFDEFileName.Text;
  if OpenDialog1.Execute then
    FileNameEditKSeFDEFileName.Text := OpenDialog1.FileName;
end;

procedure TForm1.ButtonKSeFDDownloadClick(Sender: TObject);
var
  FileStream: TFileStream;
  KomunikatWeryfikacji: UTF8String;
begin
  FileStream := nil;
  Debug('Pobieranie faktury po numerze Ksef', True);
  if not TlgoKSeF2Utils.IsKsefNumberValid(EditKSeFDKsefNumber.Text, KomunikatWeryfikacji) then
  begin
    Debug('Nr Ksef faktury jest nieprawid³owy: ' + KomunikatWeryfikacji);
    Exit;
  end;
  try
    try
      FileStream := TFileStream.Create(FileNameEditKSeFDOutFile.Text, fmCreate);
      KSeF.InvoicesKsef(EditKSeFDKsefNumber.Text, FileStream);
      Debug('Pobrano do pliku: ' + FileNameEditKSeFDOutFile.Text);
    except
      on E: Exception do
        DebugException(E);
    end;
  finally
    if Assigned(FileStream) then
      FileStream.Free;
  end;
end;

procedure TForm1.ButtonKSeFDFClearClick(Sender: TObject);
var
  I: Integer;
begin
  ComboBoxKSeFDFSubjectType.ItemHeight := 0;
  ComboBoxKSeFDFDateType.ItemHeight := 0;
  DateTimePickerKSeFDFFrom.Date := Now;
  DateTimePickerKSeFDFTo.Checked := False;
  EditKSeFDFKsefNumber.Text := '';
  ComboBoxKSeFDFAmountType.ItemIndex := 0;
  FloatSpinEditKSeFDFFrom.Value := 0;
  FloatSpinEditKSeFDFTo.Value := 0;
  EditKSeFDFSellerNip.Text := '';
  ComboBoxKSeFDFBuyerIdentifierType.ItemIndex := 0;
  EditKSeFDFBuyerIdentifierValue.Text := '';
  EditKSeFDFCurrencyCodes.Text := '';
  ComboBoxKSeFDFInvoicingMode.ItemIndex := 0;
  ComboBoxKSeFDFIsSelfInvoicing.ItemIndex := 0;
  ComboBoxKSeFDFFormType.ItemIndex := 0;
  for I := 0 to CheckGroupKSeFDFInvoiceType.Items.Count - 1 do
    CheckGroupKSeFDFInvoiceType.Checked[I] := False;
  ComboBoxKSeFDFHasAttachment.ItemIndex := 0;
end;

procedure TForm1.ButtonKSeFDMetadataClick(Sender: TObject);
var
  Filter: TKSeF2InvoiceQueryFilters;
  Response: TKSeF2QueryInvoicesMetadataResponse;
begin
  Debug('Pobranie listy metadanych faktur', True);
  try
    Filter := GenerateFilter;
    AddObject(Filter);
    Response := KSeF.InvoicesQueryMetadata(Filter, SpinEditKSeFDPageOffset.Value,
      SpinEditKSeFDPageSize.Value, TKSeF2SortOrder(ComboBoxKSeFDSortOrder.ItemIndex));
    Debug('OdpowiedŸ: ' + Response.RawResponse);
    Debug('Iloœæ faktur: ' + IntToStr(Response.Invoices.Count));
    AddObject(Response);
  except
    on E: Exception do
      DebugException(E);
  end;
end;

procedure TForm1.ButtonKSeFDExportClick(Sender: TObject);
var
  Filter: TKSeF2InvoiceQueryFilters;
begin
  Debug('Eksport paczki faktur', True);
  try
    // Zwolnij poprzedni¹ odpowiedŸ
    if Assigned(ExportResponse) and (ListViewObj.FindData(0, Pointer(ExportResponse), True, True) = nil) then
      ExportResponse.Free;
    ExportResponse := nil;
    // Wyczyœæ nazwê pliku docelowego i zablokuj pola pobierania
    FileNameEditKSeFDEFileName.Text := '';
    GroupBoxKSeFD1.Enabled := False;
    // Generuj filtr na podstawie którego zostanie przygotowana paczka faktur
    Filter := GenerateFilter;
    AddObject(Filter);
    // Za¿¹daj przygotowania paczki faktur, zapisz nr referencyjny procesu do pola edycji.
    EditKSeFDEOperationReferenceNumber.Text := KSeF.InvoicesExportSimple(Filter,
      CheckBoxKSeFDExportMetaOnly.Checked, TKSeF2CompressionType(ComboBoxKSeFDExportFormat.ItemIndex));
    Debug('Numer referencyjny operacji: ' + EditKSeFDEOperationReferenceNumber.Text);
  except
    on E: Exception do
      DebugException(E);
  end;
end;

procedure TForm1.ButtonKSeFDStatusClick(Sender: TObject);
const
  FILEEXT: array[0..2] of String = ('.zip', '.zip', '.tgz');
var
  Response: TKSeF2InvoiceExportStatusResponse;
begin
  Debug('Pobranie statusu eksportu paczki faktur', True);
  try
    // Pobierz status procesu przygotowania paczki faktur
    Response := KSeF.InvoicesExportStatus(EditKSeFDEOperationReferenceNumber.Text);
    // Napisz informacje o statusie
    Debug('OdpowiedŸ: ' + Response.RawResponse);
    Debug('Status: ' + IntToStr(Response.Status.Code));
    Debug('Opis: ' + Response.Status.Description);
    // Status = 200 czyli zakoñczono proces tworzenia paczki na serwerze
    if (Response.Status.Code = 200) then
    begin
      // Czy odpowiedŸ zawiera jakiekolwiek czêœci paczki?
      // Jeœli tak to zezwól na pobranie
      if (Response.Package.Parts.Count > 0) then
      begin
        Debug('Iloœæ czêœci: ' + IntToStr(Response.Package.Parts.Count));
        if Assigned(ExportResponse) and (ListViewObj.FindData(0, Pointer(ExportResponse), True, True) = nil) then
        begin
          ExportResponse.Free;
          ExportResponse := nil;
        end;
        // Zachowaj odpowiedŸ zapytania o status - zawiera informacje o czêœciach paczki.
        // Bêdzie potrzebna przy pobieraniu czêœci.
        ExportResponse := Response;
        // Odblokuj mo¿liwoœæ pobrania paczki.
        GroupBoxKSeFD1.Enabled := True;
        // Ustaw domyœln¹ nazwê pliku paczki.
        FileNameEditKSeFDEFileName.Text := EditKSeFDEOperationReferenceNumber.Text +
          FILEEXT[ComboBoxKSeFDExportFormat.ItemIndex];
      end
      else
        Debug('Brak faktur w zadanym przedziale i filtrze.');
    end;
    AddObject(Response);
  except
    on E: Exception do
      DebugException(E);
  end;
end;

procedure TForm1.ButtonKSeFDEDownloadClick(Sender: TObject);
var
  FileStream: TFileStream;
begin
  FileStream := nil;
  Debug('Pobieranie paczki faktur', True);
  if (not Assigned(ExportResponse)) or (not Assigned(ExportResponse.Package)) or (ExportResponse.Package.InvoiceCount = 0) then
  begin
    MessageDlg('Brak faktur w zadanym przedziale.', mtInformation, [mbOK], 0);
    Exit;
  end;
  try
    try
      // Tworzymy strumieñ wyjœciowy z paczk¹.
      FileStream := TFileStream.Create(FileNameEditKSeFDEFileName.Text, fmCreate);
      // Pobieramy paczkê. Pobrane i odzyfrowane zostan¹ wszystkie czêœci.
      KSeF.InvoicesExportDownload(ExportResponse, FileStream);
      Debug('Pobrano do pliku: ' + FileNameEditKSeFDEFileName.Text);
    except
      on E: Exception do
        DebugException(E);
    end;
  finally
    if Assigned(FileStream) then
      FileStream.Free;
  end;
end;

procedure TForm1.ButtonKSeFTKGenerateClick(Sender: TObject);
var
  Response: TKSeF2GenerateTokenResponse;
  Perms: TKSeF2TokenPermissions;
  Perm: TKSeF2TokenPermissionType;
begin
  Debug('Wygenerowanie nowego tokena', True);
  try
    Perms := [];
    for Perm := Low(TKSeF2TokenPermissionType) to High(TKSeF2TokenPermissionType) do
      if CheckGroupKSeFTKPermisions.Checked[Ord(Perm)] then
        Include(Perms, Perm);
    Response := KSeF.TokensGenerate(Perms, EditKSeFTKDescription.Text);
    Debug('OdpowiedŸ: ' + Response.RawResponse);
    Debug('Utworzono token: ' + Response.Token);
    Debug('Nr ref: ' + Response.ReferenceNumber);
    AddObject(Response);
  except
    on E: Exception do
      DebugException(E);
  end;
end;

procedure TForm1.ButtonKSeFTKListClick(Sender: TObject);
var
  Response: TKSeF2QueryTokensResponse;
  Status: TKSeF2AuthenticationTokenStatus;
  Statuses: TKSeF2AuthenticationTokenStatuses;
begin
  Debug('Pobranie listy wygenerowanych tokenów', True);
  try
    Statuses := [];
    for Status := Low(TKSeF2AuthenticationTokenStatus) to High(TKSeF2AuthenticationTokenStatus) do
      if CheckGroupKSeFTKStatus.Checked[Ord(Status)] then
        Include(Statuses, Status);
    Response := KSeF.TokensList(Statuses, EditKSeFTKDescrFlt.Text,
      EditKSeFTKAuthorIdentifier.Text,
      TKSeF2TokenAuthorIdentifierType(ComboBoxKSeFTKAuthorIdentifierType.ItemIndex),
      SpinEditKSeFTKPageSize.Value, EditKSeFTKContinuationToken.Text);
    Debug('OdpowiedŸ: ' + Response.RawResponse);
    Debug('Iloœæ tokenów: ' + IntToStr(Response.Tokens.Count));
    AddObject(Response);
    EditKSeFTKContinuationToken.Text := Response.ContinuationToken;
  except
    on E: Exception do
      DebugException(E);
  end;
end;

procedure TForm1.ButtonKSeFTKStatusClick(Sender: TObject);
var
  Response: TKSeF2TokenStatusResponse;
begin
  Debug('Pobranie statusu tokena', True);
  try
    Response := KSeF.TokensStatus(EditKSeFTKSReferenceNumber.Text);
    Debug('OdpowiedŸ: ' + Response.RawResponse);
    AddObject(Response);
  except
    on E: Exception do
      DebugException(E);
  end;
end;

procedure TForm1.ButtonKSeFTKDeleteClick(Sender: TObject);
begin
  Debug('Uniewa¿nienie tokena', True);
  try
    KSeF.TokensRevoke(EditKSeFTKDReferenceNumber.Text);
    Debug('Uniewa¿niono');
  except
    on E: Exception do
      DebugException(E);
  end;
end;

procedure TForm1.Button1Click(Sender: TObject);
begin
  StringGridDTUPSubunits.RowCount := StringGridDTUPSubunits.RowCount + 1;
end;

procedure TForm1.ButtonKSeFDTUtworzPodmiotClick(Sender: TObject);
var
  Request: TKSeF2SubjectCreateRequest;
  I: Integer;
  Subunit: TKSeF2Subunit;
begin
  Request := nil;
  Debug('Utworzenie podmiotu', True);
  try
    try
      Request := TKSeF2SubjectCreateRequest.Create(nil, '');
      Request.SubjectNip := EditKSeFDTUPSubjectNip.Text;
      if ComboBoxKSeFDTUPSubjectType.ItemIndex >= 0 then
        Request.SubjectType := TKSeF2SubjectType(ComboBoxKSeFDTUPSubjectType.ItemIndex);
      for I := 1 to StringGridDTUPSubunits.RowCount - 1 do
        if (StringGridDTUPSubunits.Cells[0, I] <> '') or (StringGridDTUPSubunits.Cells[1, I] <> '') then
        begin
          Subunit := TKSeF2Subunit.Create(nil, '');
          Subunit.SubjectNip := StringGridDTUPSubunits.Cells[0, I];
          Subunit.Description := StringGridDTUPSubunits.Cells[1, I];
          Request.Subunits.Add(Subunit);
        end;
      Request.Description := EditKSeFDTUPDescription.Text;
      Request.CreatedDate := DateTimePickerKSeFDTUPCreationDate.DateTime;
      Debug('Zapytanie: ' + Request.AsJSONString);
      KSeF.TestdataSubject(Request);
      Debug('Wykonano');
    except
      on E: Exception do
        DebugException(E);
    end;
  finally
    if Assigned(Request) then
      Request.Free;
  end;
end;

procedure TForm1.ButtonKSeFDTUsunPodmiotClick(Sender: TObject);
begin
  Debug('Usuniêcie podmiotu', True);
  try
    KSeF.TestdataSubjectRemove(EditKSeFDTUsPSubjectNip.Text);
    Debug('Wykonano');
  except
    on E: Exception do
      DebugException(E);
  end;
end;

procedure TForm1.ButtonKSeFDTUtworzOsobeClick(Sender: TObject);
var
  Request: TKSeF2PersonCreateRequest;
begin
  Request := nil;
  Debug('Utworzenie osoby fizycznej', True);
  try
    Request := TKSeF2PersonCreateRequest.Create(nil, '');
    Request.Nip := EditKSeFDTUONip.Text;
    Request.Pesel := EditKSeFDTUOPesel.Text;
    Request.Description := EditKSeFDTUODescription.Text;
    if DateTimePickerKSeFDTUOCreationDate.Checked then
      Request.CreatedDate := DateTimePickerKSeFDTUOCreationDate.DateTime;
    AddObject(Request);
    Debug('Zapytanie: ' + Request.AsJSONString);
    KSeF.TestdataPerson(Request);
    Debug('Wykonano');
  except
    on E: Exception do
      DebugException(E);
  end;
end;

procedure TForm1.ButtonKSeFDTUsunOsobeClick(Sender: TObject);
begin
  Debug('Usuniêcie osoby fizycznej', True);
  try
    KSeF.TestdataSubjectRemove(EditKSeFDTUsPSubjectNip.Text);
    Debug('Wykonano');
  except
    on E: Exception do
      DebugException(E);
  end;
end;

procedure TForm1.ButtonKSeFGetPublicKeyCertificatesClick(Sender: TObject);
var
  Response: TKSeF2PublicKeyCertificateResponse;
  I: Integer;
  BStream: TMemoryStream;

function LoadKey(AKeyData: String): TlgoRSAPublicKey;
const
 BC = '-----BEGIN CERTIFICATE-----'#10;
 BE = '-----END CERTIFICATE-----';
begin
  BStream := TMemoryStream.Create;
  BStream.Write(BC[1], Length(BC));
  BStream.Write(AKeyData[1], Length(AKeyData));
  BStream.Write(BE[1], Length(BE));
  BStream.Position := 0;
  Result :=  TlgoRSAPublicKey.CreateKey(KSeF.RSAPublicKeyClass, BStream, letPEM);
  FreeAndNil(BStream);
end;

begin
  BStream := nil;
  Debug('Pobieranie kluczy publicznych', True);
  try
    Response := KSeF.SecurityPublicKeyCertificates(TlgoKSeFGateType(ComboBoxKSeFPKCertBramka.ItemIndex));
    Debug('OdpowiedŸ: ' + Response.RawResponse);
    AddObject(Response);

    // Zainstaluj pobrane klucze
    for I := 0 to Response.Items.Count - 1 do
    begin
      if kuKsefTokenEncryption in Response.Items[I].Usage then
        KSeF.RSATokenEncKey[TlgoKSeFGateType(ComboBoxKSeFPKCertBramka.ItemIndex)]
          := LoadKey(Response.Items[I].Certificate);
      if kuSymmetricKeyEncryption in Response.Items[I].Usage then
        KSeF.RSASymmetricKeyEncKey[TlgoKSeFGateType(ComboBoxKSeFPKCertBramka.ItemIndex)]
          := LoadKey(Response.Items[I].Certificate);
    end;

  except
    on E: Exception do
      DebugException(E);
  end;
  if Assigned(BStream) then
    BStream.Free;
end;

procedure TForm1.ButtonKSeFLoadKeyTokenClick(Sender: TObject);
begin
  PopupMenuKeys.PopupComponent := ButtonKSeFLoadKeyToken;
  PopupMenuKeys.PopUp(Mouse.CursorPos.X, Mouse.CursorPos.Y);
end;

procedure TForm1.ButtonKSeFLoadKeyKeyExClick(Sender: TObject);
begin
  PopupMenuKeys.PopupComponent := ButtonKSeFLoadKeyKeyEx;
  PopupMenuKeys.PopUp(Mouse.CursorPos.X, Mouse.CursorPos.Y);
end;

procedure TForm1.ButtonFileNameEditKSeFIDocClick(Sender: TObject);
begin
  OpenDialog1.FileName := FileNameEditKSeFIDoc.Text;
  if OpenDialog1.Execute then
    FileNameEditKSeFIDoc.Text := OpenDialog1.FileName;
end;

procedure TForm1.ButtonKSeFLHashGet1Click(Sender: TObject);
begin
  ObliczHashPliku(EditKSeFLHash1);
end;

procedure TForm1.ButtonKSeFLHashGet2Click(Sender: TObject);
begin
  ObliczHashPliku(EditKSeFLHash2);
end;

procedure TForm1.ButtonKSeFLGen1Click(Sender: TObject);
begin
  EditKSeFLLink.Text := TlgoKSeF2VerificationLinkService.BuildInvoiceVerificationUrl(
    EditKSeFLNIP1.Text, DateTimePickerKSeFLDataWyst1.Date, EditKSeFLHash1.Text,
    TlgoKSeFGateType(ComboBoxKSeFLBramka1.ItemIndex));
end;

procedure TForm1.ButtonKSeFLGen2Click(Sender: TObject);
begin
  if ComboBoxLCertificate2.ItemIndex >= 0 then
    EditKSeFLLink1.Text := TlgoKSeF2VerificationLinkService.BuildCertificateVerificationUrl(
      EditKSeFLNIP2.Text, TlgoKSeFIdentifierType(ComboBoxKSeFLIdentifierType2.ItemIndex),
      EditKSeFLIdentifier2.Text, EditKSeFLHash2.Text, TlgoCertificate(Certificates[ComboBoxLCertificate2.ItemIndex]),
      TlgoKSeFGateType(ComboBoxKSeFLBramka2.ItemIndex), KSeF.Base64EncoderClass)
  else
    MessageDlg('Wybierz certyfikat', mtInformation, [mbOK], 0);
end;

procedure TForm1.Button4Click(Sender: TObject);
begin
  OpenDialog1.FileName := FileNameEditKSeFDMetaFile.Text;
  if OpenDialog1.Execute then
    FileNameEditKSeFDMetaFile.Text := OpenDialog1.FileName;
end;

procedure TForm1.ButtonKSeFDMetaLoadClick(Sender: TObject);
var
  FileStream: TFileStream;
  Metadata: TKSeF2QueryInvoicesMetadataResponse;
begin
  FileStream := nil;
  Debug('£adowanie metadanych z pliku.', True);
  try
    FileStream := TFileStream.Create(FileNameEditKSeFDMetaFile.Text, fmOpenRead);
    Metadata := TlgoKSeF2Utils.LoadInvoiceMetadataFromStream(FileStream);
    AddObject(Metadata);
    Debug('Wczytano z pliku ' + FileNameEditKSeFDMetaFile.Text);
  finally
    if Assigned(FileStream) then
      FileStream.Free;
  end;
end;

procedure TForm1.ButtonKSeFColIdAddClick(Sender: TObject);
var
  Request: TKSeF2GenerateCollectiveIdentifierRequest;
  Invoice: TKSeF2CollectiveIdentifierInvoice;
  NrRef: String;
  I: Integer;
begin
  Debug('Generowanie identyfikatora zbiorczego', True);
  Request := TKSeF2GenerateCollectiveIdentifierRequest.Create(nil, '');
  with StringGridKSeFColId do
  begin
    for I := 1 to RowCount - 1 do
      if Cells[0, I] <> '' then
      begin
        Invoice := TKSeF2CollectiveIdentifierInvoice.Create(nil, '');
        Invoice.KsefNumber := Cells[0, I];
        if (Cells[1, I] <> '') and (Cells[2, I] <> '') then
        begin
          Invoice.Payment := TKSeF2CollectiveIdentifierInvoicePayment.Create(Invoice);
          Invoice.Payment.Amount := StrToFloatDef(Cells[1, I], 0);
          Invoice.Payment.Currency := Cells[2, I];
        end;
        Invoice.Description := Cells[3, I];
        Request.Invoices.Add(Invoice);
      end;
  end;
  AddObject(Request);
  try
    NrRef := KSeF.CollectiveIdentifiersSimple(Request);
    Debug('Utworzono identyfikator: ' + NrRef);
  except
    on E: Exception do
      DebugException(E);
  end;
end;

procedure TForm1.ButtonKSeFColIdCzyscClick(Sender: TObject);
var
  I, J: Integer;
begin
  StringGridKSeFColId.RowCount := 5;
  for I := 1 to StringGridKSeFColId.RowCount - 1 do
    for J := 0 to StringGridKSeFColId.ColCount - 1 do
      StringGridKSeFColId.Cells[J, I] := '';
end;

procedure TForm1.ButtonColIdDodajWClick(Sender: TObject);
begin
  StringGridKSeFColId.RowCount := StringGridKSeFColId.RowCount + 1;
end;

procedure TForm1.ButtonKSeFColIdQueryClick(Sender: TObject);
var
  Request: TKSeF2CollectiveIdentifiersQueryRequest;
  Response: TKSeF2CollectiveIdentifiersQueryResponse;
begin
  Debug('Generowanie identyfikatora zbiorczego', True);
  Request := TKSeF2CollectiveIdentifiersQueryRequest.Create(nil, '');
  Request.DateCreatedFrom := DateTimePickerColIdOd.DateTime;
  Request.DateCreatedTo := DateTimePickerColIdDo.DateTime;
  Request.CollectiveIdentifierNumber := EditColIdQNr.Text;
  Request.InvoiceCountFrom := SpinEditColIdOd.Value;
  Request.InvoiceCountTo := SpinEditColIdOd.Value;
  Request.CreatedInCurrentContext := CheckBoxColIdCtx.Checked;
  AddObject(Request);
  try
    Response := KSeF.CollectiveidentifiersQuery(Request, EditColIdQTok.Text, SpinEditColIdQPage.Value);
    AddObject(Response);
    Debug('OdpowiedŸ: ' + Response.RawResponse);
    EditColIdQTok.Text := Response.ContinuationToken;
  except
    on E: Exception do
      DebugException(E);
  end;
end;

procedure TForm1.ButtonKSeFColIdInvoicesClick(Sender: TObject);
var
  Response: TKSeF2CollectiveIdentifierInvoicesQueryResponse;
begin
  Debug('Pobranie listy faktur wchodz¹cych w sk³ad identyfikatora zbiorczego', True);
  if EditColIdIId.Text = '' then
  begin
    MessageDlg('WprowadŸ identyfikator', mtInformation, [mbOK], 0);
    Exit;
  end;
  try
    Response := KSeF.CollectiveIdentifiersInvoices(EditColIdIId.Text, EditColIdITok.Text, SpinEditColIdIPage.Value);
    AddObject(Response);
    Debug('OdpowiedŸ: ' + Response.RawResponse);
    EditColIdITok.Text := Response.ContinuationToken;
  except
    on E: Exception do
      DebugException(E);
  end;
end;

procedure TForm1.ButtonKSeFColIdKsefClick(Sender: TObject);
var
  Response: TKSeF2CollectiveIdentifiersByKsefNumberQueryResponse;
begin
  Debug('Pobranie listy identyfikatorów zbiorczych po numerze KSeF', True);
  if EditColIdKIdNr.Text = '' then
  begin
    MessageDlg('WprowadŸ identyfikator', mtInformation, [mbOK], 0);
    Exit;
  end;
  try
    Response := KSeF.CollectiveIdentifiersKsef(EditColIdKIdNr.Text, EditColIdKTok.Text, SpinEditColIdKPage.Value);
    AddObject(Response);
    Debug('OdpowiedŸ: ' + Response.RawResponse);
    EditColIdITok.Text := Response.ContinuationToken;
  except
    on E: Exception do
      DebugException(E);
  end;
end;

procedure TForm1.ButtonKSeFAStatusR2Click(Sender: TObject);
var
  Response: TKSeF2AuthenticationOperationStatusResponseRev2;
begin
  Debug('Pobranie statusu uwierzytelniania (Rev2)', True);
  try
    Response := KSeF.AuthStatusRev2;
    Debug('OdpowiedŸ: ' + Response.RawResponse);
    Debug('  StartDate: ' + DateTimeToStr(Response.StartDate));
    Debug('  AuthenticationMethod: ' + Response.AuthenticationMethodInfo.DisplayName);
    Debug('  Status.Code: ' + IntToStr(Response.Status.Code));
    Debug('  Status.Description: ' + Response.Status.Description);
    Debug('  IsTokenRedeemed: ' + BoolToStr(Response.IsTokenRedeemed));
    Debug('  LastTokenRefreshDate: ' + DateTimeToStr(Response.LastTokenRefreshDate));
    Debug('  RefreshTokenValidUntil: ' + DateTimeToStr(Response.RefreshTokenValidUntil));
    if Response.Status.Code >= 400 then
    begin
      GroupBoxKSeFA1.Enabled := True;
      GroupBoxKSeFA2.Enabled := True;
      GroupBoxKSeFA3.Enabled := True;
      GroupBoxKSeFA4.Enabled := True;
      GroupBoxKSeFA5.Enabled := False;
      GroupBoxKSeFA6.Enabled := False;
    end;
    AddObject(Response);
  except
    on E: Exception do
      DebugException(E);
  end;
end;

procedure TForm1.ButtonKSeFASessionsR2Click(Sender: TObject);
var
  Response: TKSeF2AuthenticationListResponseRev2;
begin
  Debug('Pobranie listy aktywnych sesji (Rev2)', True);
  try
    Response := KSeF.AuthSessionsRev2;
    Debug('OdpowiedŸ: ' + Response.RawResponse);
    Debug('  Items.Count: ' + IntToStr(Response.Items.Count));
    AddObject(Response);
  except
    on E: Exception do
      DebugException(E);
  end;
end;

procedure TForm1.ButtonKSeFTKGenerateR2Click(Sender: TObject);
var
  Response: TKSeF2GenerateTokenResponseRev2;
  Perms: TKSeF2TokenPermissions;
  Perm: TKSeF2TokenPermissionType;
  ValidFrom, ValidTo: TDateTime;
begin
  Debug('Wygenerowanie nowego tokena (Rev2)', True);
  try
    Perms := [];
    for Perm := Low(TKSeF2TokenPermissionType) to High(TKSeF2TokenPermissionType) do
      if CheckGroupKSeFTKPermisions.Checked[Ord(Perm)] then
        Include(Perms, Perm);
    if not DateTimePickerKSeFTKValidFromR2.Checked then
      ValidFrom := 0
    else
      ValidFrom := DateTimePickerKSeFTKValidFromR2.DateTime;
    if not DateTimePickerKSeFTKValidToR2.Checked then
      ValidTo := 0
    else
      ValidTo := DateTimePickerKSeFTKValidToR2.DateTime;
    Response := KSeF.TokensGenerateRev2(Perms, EditKSeFTKDescription.Text,
      ValidFrom, ValidTo);
    Debug('OdpowiedŸ: ' + Response.RawResponse);
    Debug('Utworzono token: ' + Response.Token);
    Debug('Nr ref: ' + Response.ReferenceNumber);
    AddObject(Response);
  except
    on E: Exception do
      DebugException(E);
  end;
end;

procedure TForm1.ButtonKSeFTKListR2Click(Sender: TObject);
var
  Response: TKSeF2QueryTokensResponseRev2;
  Status: TKSeF2TokenStatusFilterItemRev2;
  Statuses: TKSeF2TokenStatusFilterRev2;
  ValidFrom, ValidTo: TDateTime;
begin
  Debug('Pobranie listy wygenerowanych tokenów (Rev2)', True);
  try
    Statuses := [];
    for Status := Low(TKSeF2TokenStatusFilterItemRev2) to High(TKSeF2TokenStatusFilterItemRev2) do
      if CheckGroupKSeFTKStatusR2.Checked[Ord(Status)] then
        Include(Statuses, Status);
    if not DateTimePickerKSeFTKFValidFromR2.Checked then
      ValidFrom := 0
    else
      ValidFrom := DateTimePickerKSeFTKFValidFromR2.DateTime;
    if not DateTimePickerKSeFTKFValidToR2.Checked then
      ValidTo := 0
    else
      ValidTo := DateTimePickerKSeFTKFValidToR2.DateTime;
    Response := KSeF.TokensListRev2(Statuses, EditKSeFTKDescrFltR2.Text,
      EditKSeFTKAuthorIdentifierR2.Text,
      TKSeF2TokenAuthorIdentifierType(ComboBoxKSeFTKAuthorIdentifierTypeR2.ItemIndex),
      ValidFrom, ValidTo, SpinEditKSeFTKPageSizeR2.Value, EditKSeFTKContinuationTokenR2.Text);
    Debug('OdpowiedŸ: ' + Response.RawResponse);
    Debug('Iloœæ tokenów: ' + IntToStr(Response.Tokens.Count));
    AddObject(Response);
    EditKSeFTKContinuationToken.Text := Response.ContinuationToken;
  except
    on E: Exception do
      DebugException(E);
  end;
end;

procedure TForm1.ButtonKSeFTKStatusR2Click(Sender: TObject);
var
  Response: TKSeF2TokenStatusResponseRev2;
begin
  Debug('Pobranie statusu tokena (Rev2)', True);
  try
    Response := KSeF.TokensStatusRev2(EditKSeFTKSReferenceNumber.Text);
    Debug('OdpowiedŸ: ' + Response.RawResponse);
    AddObject(Response);
  except
    on E: Exception do
      DebugException(E);
  end;
end;

procedure TForm1.ButtonKSeFTKApproveClick(Sender: TObject);
begin
  Debug('Zatwierdzanie tokena', True);
  try
    KSeF.TokensApprove(EditKSeFTKAReferenceNumber.Text);
    Debug('Zatwierdzono');
  except
    on E: Exception do
      DebugException(E);
  end;
end;

procedure TForm1.ButtonKSeFIntIdCreateClick(Sender: TObject);
begin
  Debug('Tworzenie identyfikatora wewnêtrznego', True);
  try
    KSeF.InternalIdsCreate(EditKSeFIntIdId.Text, EditKSeFIntIdName.Text);
    Debug('Utworzono.');
  except
    on E: Exception do
      DebugException(E);
  end;
end;

procedure TForm1.ButtonKSeFIntIdUpdateClick(Sender: TObject);
begin
  Debug('Tworzenie identyfikatora wewnêtrznego', True);
  try
    KSeF.InternalIdsUpdate(EditKSeFIntIdId1.Text, EditKSeFIntIdName1.Text);
    Debug('Zaktualizowano.');
  except
    on E: Exception do
      DebugException(E);
  end;
end;

procedure TForm1.ButtonKSeFIntIdQueryClick(Sender: TObject);
var
  Response: TKSeF2QueryInternalIdsResponse;
begin
  Debug('TPobranie listy identyfikatorów wewnêtrznych', True);
  try
    Response := KSeF.InternalIdsQuery(EditKSeFIntIdId2.Text, EditKSeFIntIdName2.Text,
      EditKSeFIntIdContTok.Text, SpinEditKSeFIntIdPageSize.Value);
    Debug('Pobrano wierszy: ' + IntToStr(Response.InternalIds.Count));
    AddObject(Response);
  except
    on E: Exception do
      DebugException(E);
  end;
end;

procedure TForm1.ButtonKSeFIntIKdGenClick(Sender: TObject);
begin
  EditKSeFIntIdGen.Text := TlgoKSeF2Utils.CreateInternalId(EditKSeFIntIdGNIP.Text, EditKSeFIntIdNumber.Text);
end;

procedure TForm1.ButtonKSeFLContextClick(Sender: TObject);
var
  Response: TKSeF2EffectiveContextLimits;
begin
  Debug('Pobranie limitów dla bie¿¹cego kontekstu', True);
  try
    Response := KSeF.LimitsContext;
    Debug('OdpowiedŸ: ' + Response.RawResponse);
    AddObject(Response);
  except
    on E: Exception do
      DebugException(E);
  end;
end;

procedure TForm1.ButtonKSeFLSubjectClick(Sender: TObject);
var
  Response: TKSeF2EffectiveSubjectLimits;
begin
  Debug('Pobranie limitów dla bie¿¹cego podmiotu', True);
  try
    Response := KSeF.LimitsSubject;
    Debug('OdpowiedŸ: ' + Response.RawResponse);
    AddObject(Response);
  except
    on E: Exception do
      DebugException(E);
  end;
end;

procedure TForm1.ButtonKSeFLRateClick(Sender: TObject);
var
  Response: TKSeF2EffectiveApiRateLimits;
begin
  Debug('Pobranie aktualnie obowi¹zuj¹cych limitów API', True);
  try
    Response := KSeF.LimitsRate;
    Debug('OdpowiedŸ: ' + Response.RawResponse);
    AddObject(Response);
  except
    on E: Exception do
      DebugException(E);
  end;
end;

procedure TForm1.ButtonKSeFLTokensClick(Sender: TObject);
var
  Response: TKSeF2TokenLimitsResponse;
begin
  Debug('Pobranie danych o limicie tokenów', True);
  try
    Response := KSeF.TokensLimits;
    Debug('OdpowiedŸ: ' + Response.RawResponse);
    AddObject(Response);
  except
    on E: Exception do
      DebugException(E);
  end;
end;

procedure TForm1.ButtonKSeFLCertsClick(Sender: TObject);
var
  Response: TKSeF2CertificateLimitsResponse;
begin
  Debug('Pobranie danych o limitach certyfikatów', True);
  try
    Response := KSeF.CertificatesLimits;
    Debug('OdpowiedŸ: ' + Response.RawResponse);
    AddObject(Response);
  except
    on E: Exception do
      DebugException(E);
  end;
end;

end.
