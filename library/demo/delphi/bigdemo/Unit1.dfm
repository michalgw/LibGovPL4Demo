object Form1: TForm1
  Left = 270
  Top = 12
  Width = 931
  Height = 825
  Caption = 'LibGovPL 4 Demo'
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'Tahoma'
  Font.Style = []
  OldCreateOrder = True
  OnClose = FormClose
  OnCreate = FormCreate
  OnDestroy = FormDestroy
  PixelsPerInch = 96
  TextHeight = 13
  object Splitter1: TSplitter
    Left = 0
    Top = 674
    Width = 915
    Height = 5
    Cursor = crVSplit
    Align = alBottom
  end
  object PageControl1: TPageControl
    Left = 0
    Top = 0
    Width = 915
    Height = 674
    ActivePage = TabSheetSetup
    Align = alClient
    MultiLine = True
    TabOrder = 0
    object TabSheetSetup: TTabSheet
      Caption = 'Setup'
      object Panel1: TScrollBox
        Left = 0
        Top = 0
        Width = 907
        Height = 601
        Align = alClient
        TabOrder = 0
        object Panel7: TPanel
          Left = 0
          Top = 0
          Width = 903
          Height = 577
          Align = alTop
          BevelOuter = bvNone
          Caption = 'Panel7'
          TabOrder = 0
          DesignSize = (
            903
            577)
          object Label6: TLabel
            Left = 3
            Top = 138
            Width = 30
            Height = 13
            Caption = 'Signer'
          end
          object Label10: TLabel
            Left = 3
            Top = 230
            Width = 31
            Height = 13
            Caption = 'Zip file'
          end
          object Label1: TLabel
            Left = 3
            Top = 0
            Width = 55
            Height = 13
            Caption = 'HTTP Client'
          end
          object Label2: TLabel
            Left = 3
            Top = 23
            Width = 123
            Height = 13
            Caption = 'Random nmber generator'
          end
          object Label11: TLabel
            Left = 3
            Top = 46
            Width = 77
            Height = 13
            Caption = 'Base64 Encoder'
          end
          object Label3: TLabel
            Left = 3
            Top = 69
            Width = 48
            Height = 13
            Caption = 'MD5 Hash'
          end
          object Label4: TLabel
            Left = 3
            Top = 92
            Width = 53
            Height = 13
            Caption = 'SHA1 Hash'
          end
          object Label5: TLabel
            Left = 3
            Top = 115
            Width = 69
            Height = 13
            Caption = 'SHA-256 Hash'
          end
          object Label7: TLabel
            Left = 3
            Top = 161
            Width = 86
            Height = 13
            Caption = 'eDeklaracja SOAP'
          end
          object Label8: TLabel
            Left = 3
            Top = 184
            Width = 48
            Height = 13
            Caption = 'XML C14N'
          end
          object Label9: TLabel
            Left = 3
            Top = 207
            Width = 57
            Height = 13
            Caption = 'XML Reader'
          end
          object Label12: TLabel
            Left = 3
            Top = 253
            Width = 91
            Height = 13
            Caption = 'AES256 Encryption'
          end
          object Label13: TLabel
            Left = 3
            Top = 276
            Width = 74
            Height = 13
            Caption = 'RSA encryption'
          end
          object Label24: TLabel
            Left = 3
            Top = 299
            Width = 97
            Height = 13
            Caption = 'XAdES - Rodzaj SHA'
          end
          object Label25: TLabel
            Left = 3
            Top = 322
            Width = 126
            Height = 13
            Caption = 'XAdES - Dolacz date i czas'
          end
          object Label26: TLabel
            Left = 3
            Top = 339
            Width = 133
            Height = 13
            Caption = 'eDeklaracja - kanonizuj XML'
          end
          object Label33: TLabel
            Left = 3
            Top = 356
            Width = 136
            Height = 13
            Caption = 'JPK - Klucz RSA produkcyjny'
          end
          object Label34: TLabel
            Left = 3
            Top = 379
            Width = 116
            Height = 13
            Caption = 'JPK - Klucz RSA testowy'
          end
          object Label115: TLabel
            Left = 2
            Top = 401
            Width = 108
            Height = 13
            Caption = 'Plik biblioteki libxml2.dll'
          end
          object SBFileNameEditJPKRSAProd: TSpeedButton
            Tag = 1
            Left = 835
            Top = 356
            Width = 23
            Height = 22
            Anchors = [akTop, akRight]
            Caption = '...'
            OnClick = SBFileNameEditJPKRSAProdClick
          end
          object SBFileNameEditJPKRSATest: TSpeedButton
            Tag = 2
            Left = 835
            Top = 379
            Width = 23
            Height = 22
            Anchors = [akTop, akRight]
            Caption = '...'
            OnClick = SBFileNameEditJPKRSAProdClick
          end
          object SBFilenameEditLibXML2: TSpeedButton
            Tag = 6
            Left = 836
            Top = 401
            Width = 23
            Height = 22
            Anchors = [akTop, akRight]
            Caption = '...'
            OnClick = SBFileNameEditJPKRSAProdClick
          end
          object Label120: TLabel
            Left = 1
            Top = 427
            Width = 107
            Height = 13
            Caption = 'Plik biblioteki PKCS#11'
          end
          object SpeedButton28: TSpeedButton
            Tag = 34
            Left = 836
            Top = 424
            Width = 23
            Height = 22
            Anchors = [akTop, akRight]
            Caption = '...'
            OnClick = SBFileNameEditJPKRSAProdClick
          end
          object Label121: TLabel
            Left = 2
            Top = 449
            Width = 89
            Height = 13
            Caption = 'Plik biblioteki libxslt'
          end
          object SpeedButton33: TSpeedButton
            Tag = 39
            Left = 836
            Top = 449
            Width = 23
            Height = 22
            Anchors = [akTop, akRight]
            Caption = '...'
            OnClick = SBFileNameEditJPKRSAProdClick
          end
          object Label122: TLabel
            Left = 2
            Top = 473
            Width = 95
            Height = 13
            Caption = 'Plik biblioteki libexslt'
          end
          object SpeedButton34: TSpeedButton
            Tag = 40
            Left = 836
            Top = 473
            Width = 23
            Height = 22
            Anchors = [akTop, akRight]
            Caption = '...'
            OnClick = SBFileNameEditJPKRSAProdClick
          end
          object ComboBoxHTTPCli: TComboBox
            Left = 361
            Top = 0
            Width = 498
            Height = 21
            Style = csDropDownList
            Anchors = [akLeft, akTop, akRight]
            ItemHeight = 13
            TabOrder = 0
          end
          object ComboBoxRandGen: TComboBox
            Left = 361
            Top = 23
            Width = 498
            Height = 21
            Style = csDropDownList
            Anchors = [akLeft, akTop, akRight]
            ItemHeight = 13
            TabOrder = 1
          end
          object ComboBoxBase64: TComboBox
            Left = 361
            Top = 46
            Width = 498
            Height = 21
            Style = csDropDownList
            Anchors = [akLeft, akTop, akRight]
            ItemHeight = 13
            TabOrder = 2
          end
          object ComboBoxMD5: TComboBox
            Left = 361
            Top = 69
            Width = 498
            Height = 21
            Style = csDropDownList
            Anchors = [akLeft, akTop, akRight]
            ItemHeight = 13
            TabOrder = 3
          end
          object ComboBoxSHA1: TComboBox
            Left = 361
            Top = 92
            Width = 498
            Height = 21
            Style = csDropDownList
            Anchors = [akLeft, akTop, akRight]
            ItemHeight = 13
            TabOrder = 4
          end
          object ComboBoxSHA256: TComboBox
            Left = 361
            Top = 115
            Width = 498
            Height = 21
            Style = csDropDownList
            Anchors = [akLeft, akTop, akRight]
            ItemHeight = 13
            TabOrder = 5
          end
          object ComboBoxSign: TComboBox
            Left = 361
            Top = 138
            Width = 498
            Height = 21
            Style = csDropDownList
            Anchors = [akLeft, akTop, akRight]
            ItemHeight = 13
            TabOrder = 6
          end
          object ComboBoxEDek: TComboBox
            Left = 361
            Top = 161
            Width = 498
            Height = 21
            Style = csDropDownList
            Anchors = [akLeft, akTop, akRight]
            ItemHeight = 13
            TabOrder = 7
          end
          object ComboBoxXMLC14N: TComboBox
            Left = 361
            Top = 184
            Width = 498
            Height = 21
            Style = csDropDownList
            Anchors = [akLeft, akTop, akRight]
            ItemHeight = 13
            TabOrder = 8
          end
          object ComboBoxXMLRead: TComboBox
            Left = 361
            Top = 207
            Width = 498
            Height = 21
            Style = csDropDownList
            Anchors = [akLeft, akTop, akRight]
            ItemHeight = 13
            TabOrder = 9
          end
          object ComboBoxZip: TComboBox
            Left = 360
            Top = 230
            Width = 498
            Height = 21
            Style = csDropDownList
            Anchors = [akLeft, akTop, akRight]
            ItemHeight = 13
            TabOrder = 10
          end
          object ComboBoxAES256: TComboBox
            Left = 361
            Top = 253
            Width = 498
            Height = 21
            Style = csDropDownList
            Anchors = [akLeft, akTop, akRight]
            ItemHeight = 13
            TabOrder = 11
          end
          object ComboBoxRSAEnc: TComboBox
            Left = 361
            Top = 276
            Width = 498
            Height = 21
            Style = csDropDownList
            Anchors = [akLeft, akTop, akRight]
            ItemHeight = 13
            TabOrder = 12
          end
          object ComboBoxXAdESSHA: TComboBox
            Left = 361
            Top = 299
            Width = 498
            Height = 21
            Style = csDropDownList
            Anchors = [akLeft, akTop, akRight]
            ItemHeight = 13
            ItemIndex = 1
            TabOrder = 13
            Text = 'SHA256'
            Items.Strings = (
              'SHA1'
              'SHA256')
          end
          object CheckBoxXAdESCzas: TCheckBox
            Left = 361
            Top = 322
            Width = 308
            Height = 17
            TabOrder = 14
          end
          object CheckBoxEDekC14N: TCheckBox
            Left = 361
            Top = 339
            Width = 308
            Height = 17
            Checked = True
            State = cbChecked
            TabOrder = 15
          end
          object FileNameEditJPKRSAProd: TEdit
            Left = 361
            Top = 356
            Width = 474
            Height = 21
            Anchors = [akLeft, akTop, akRight]
            TabOrder = 16
            Text = '..\pem\prod.pem'
          end
          object FileNameEditJPKRSATest: TEdit
            Left = 361
            Top = 379
            Width = 474
            Height = 21
            Anchors = [akLeft, akTop, akRight]
            TabOrder = 17
            Text = '..\pem\test.pem'
          end
          object FilenameEditLibXML2: TEdit
            Left = 360
            Top = 401
            Width = 474
            Height = 21
            Anchors = [akLeft, akTop, akRight]
            TabOrder = 18
          end
          object FileNameEditLibPKCS11: TEdit
            Left = 360
            Top = 424
            Width = 474
            Height = 21
            Anchors = [akLeft, akTop, akRight]
            TabOrder = 19
          end
          object FileNameEditLibXlst: TEdit
            Left = 360
            Top = 449
            Width = 474
            Height = 21
            Anchors = [akLeft, akTop, akRight]
            TabOrder = 20
          end
          object FileNameEditLibExslt: TEdit
            Left = 360
            Top = 473
            Width = 474
            Height = 21
            Anchors = [akLeft, akTop, akRight]
            TabOrder = 21
          end
        end
      end
      object Panel2: TPanel
        Left = 0
        Top = 601
        Width = 907
        Height = 45
        Align = alBottom
        TabOrder = 1
        object ButtonSetup: TButton
          Left = 19
          Top = 11
          Width = 75
          Height = 25
          Caption = 'Setup'
          TabOrder = 0
          OnClick = ButtonSetupClick
        end
      end
    end
    object TabSheetCert: TTabSheet
      Caption = 'Certyfikaty'
      TabVisible = False
      object ListViewCert: TListView
        Left = 0
        Top = 0
        Width = 907
        Height = 595
        Align = alClient
        Columns = <
          item
            Caption = 'Index'
            Width = 60
          end
          item
            Caption = 'Subject name'
            Width = 200
          end
          item
            Caption = 'Valid from'
            Width = 90
          end
          item
            Caption = 'Valid to'
            Width = 90
          end
          item
            Caption = 'Serial number'
            Width = 200
          end
          item
            Caption = 'Issuer'
            Width = 300
          end
          item
            Caption = 'Subject'
            Width = 300
          end>
        HideSelection = False
        ReadOnly = True
        RowSelect = True
        TabOrder = 0
        ViewStyle = vsReport
      end
      object Panel3: TPanel
        Left = 0
        Top = 595
        Width = 907
        Height = 51
        Align = alBottom
        TabOrder = 1
        object ButtonShowCert: TButton
          Left = 14
          Top = 12
          Width = 123
          Height = 25
          Caption = 'Pokaz szczeg'#243'ly'
          TabOrder = 0
          OnClick = ButtonShowCertClick
        end
        object ButtonCertWybierz: TButton
          Left = 160
          Top = 12
          Width = 232
          Height = 25
          Caption = 'Wybierz certyfikat i pokaz informacje'
          TabOrder = 1
          OnClick = ButtonCertWybierzClick
        end
        object ButtonCertReload: TButton
          Left = 416
          Top = 12
          Width = 192
          Height = 25
          Caption = 'Odswierz liste certyfikat'#243'w'
          TabOrder = 2
          OnClick = ButtonCertReloadClick
        end
      end
    end
    object TabSheetPKCS11: TTabSheet
      Caption = 'PKCS#11'
      ImageIndex = 13
      TabVisible = False
      object GroupBox23: TGroupBox
        Left = 0
        Top = 0
        Width = 907
        Height = 74
        Align = alTop
        Caption = 'Informacje'
        TabOrder = 0
        object ButtonPKCS11Info: TButton
          Left = 13
          Top = 19
          Width = 190
          Height = 19
          Caption = 'Pokaz informacje o bibliotece PKCS11'
          TabOrder = 0
          OnClick = ButtonPKCS11InfoClick
        end
        object ButtonPKCS11Slots: TButton
          Left = 13
          Top = 45
          Width = 104
          Height = 19
          Caption = 'Pokaz liste slotow'
          TabOrder = 1
          OnClick = ButtonPKCS11SlotsClick
        end
      end
      object GroupBox24: TGroupBox
        Left = 0
        Top = 74
        Width = 907
        Height = 94
        Align = alTop
        Caption = 'Sesja'
        TabOrder = 1
        DesignSize = (
          907
          94)
        object Label124: TLabel
          Left = 6
          Top = 21
          Width = 48
          Height = 13
          Caption = 'Certyfikat'
          Color = clBtnFace
          ParentColor = False
        end
        object Label125: TLabel
          Left = 37
          Top = 45
          Width = 17
          Height = 13
          Anchors = [akTop, akRight]
          Caption = 'PIN'
          Color = clBtnFace
          ParentColor = False
        end
        object Label126: TLabel
          Left = 253
          Top = 45
          Width = 95
          Height = 13
          Caption = 'Rodzaj uzytkownika'
          Color = clBtnFace
          ParentColor = False
        end
        object ComboBoxPKCS11Cert: TComboBox
          Left = 57
          Top = 18
          Width = 468
          Height = 21
          Style = csDropDownList
          Anchors = [akLeft, akTop, akRight]
          ItemHeight = 0
          TabOrder = 0
        end
        object EditPKCS11PIN: TEdit
          Left = 57
          Top = 42
          Width = 178
          Height = 25
          PasswordChar = '*'
          TabOrder = 1
        end
        object ButtonPKCS11SesStart: TButton
          Left = 57
          Top = 66
          Width = 85
          Height = 19
          Caption = 'Rozpocznij sesje'
          TabOrder = 2
          OnClick = ButtonPKCS11SesStartClick
        end
        object ButtonPKCS11SesLogin: TButton
          Left = 148
          Top = 66
          Width = 51
          Height = 19
          Caption = 'Zaloguj'
          TabOrder = 3
          OnClick = ButtonPKCS11SesLoginClick
        end
        object ButtonPKCS11SesLogout: TButton
          Left = 205
          Top = 66
          Width = 53
          Height = 19
          Caption = 'Wyloguj'
          TabOrder = 4
          OnClick = ButtonPKCS11SesLogoutClick
        end
        object ButtonPKCS11SesClose: TButton
          Left = 265
          Top = 66
          Width = 75
          Height = 19
          Caption = 'Zakoncz sesje'
          TabOrder = 5
          OnClick = ButtonPKCS11SesCloseClick
        end
        object ButtonPKCS11SesInfo: TButton
          Left = 346
          Top = 66
          Width = 88
          Height = 19
          Caption = 'Pokaz info o sesji'
          TabOrder = 6
          OnClick = ButtonPKCS11SesInfoClick
        end
        object ComboBoxPKCS11UserType: TComboBox
          Left = 351
          Top = 42
          Width = 107
          Height = 21
          Style = csDropDownList
          ItemHeight = 13
          ItemIndex = 1
          TabOrder = 7
          Text = 'User'
          Items.Strings = (
            'SO'
            'User'
            'Context Specific')
        end
      end
    end
    object TabSheetEDekPodpisCert: TTabSheet
      Caption = 'eDeklaracja podpis certyfikatem'
      TabVisible = False
      DesignSize = (
        907
        646)
      object Label16: TLabel
        Left = 21
        Top = 19
        Width = 48
        Height = 13
        Caption = 'Certyfikat'
      end
      object Label14: TLabel
        Left = 8
        Top = 64
        Width = 67
        Height = 13
        Caption = 'Plik wejsciowy'
      end
      object Label15: TLabel
        Left = 8
        Top = 104
        Width = 65
        Height = 13
        Caption = 'Plik wynikowy'
      end
      object SpeedButton3: TSpeedButton
        Tag = 9
        Left = 664
        Top = 63
        Width = 23
        Height = 22
        Anchors = [akTop, akRight]
        Caption = '...'
        OnClick = SBFileNameEditJPKRSAProdClick
      end
      object SpeedButton4: TSpeedButton
        Tag = 10
        Left = 664
        Top = 103
        Width = 23
        Height = 22
        Anchors = [akTop, akRight]
        Caption = '...'
        OnClick = SBFileNameEditJPKRSAProdClick
      end
      object ComboBoxEdekCert: TComboBox
        Left = 94
        Top = 16
        Width = 584
        Height = 21
        Style = csDropDownList
        Anchors = [akLeft, akTop, akRight]
        ItemHeight = 0
        TabOrder = 0
      end
      object FileNameEditEDPCWej: TEdit
        Left = 94
        Top = 63
        Width = 564
        Height = 25
        Anchors = [akLeft, akTop, akRight]
        TabOrder = 1
      end
      object FileNameEditEDPCWyj: TEdit
        Left = 94
        Top = 104
        Width = 564
        Height = 25
        Anchors = [akLeft, akTop, akRight]
        TabOrder = 2
      end
      object ButtonEdekPodpiszCert: TButton
        Left = 94
        Top = 160
        Width = 75
        Height = 25
        Caption = 'Podpisz'
        TabOrder = 3
        OnClick = ButtonEdekPodpiszCertClick
      end
    end
    object TabSheetEDekPodpisAut: TTabSheet
      Caption = 'eDeklaracja podpis danymi aut.'
      TabVisible = False
      DesignSize = (
        907
        646)
      object Label17: TLabel
        Left = 8
        Top = 177
        Width = 67
        Height = 13
        Caption = 'Plik wejsciowy'
      end
      object Label18: TLabel
        Left = 8
        Top = 217
        Width = 65
        Height = 13
        Caption = 'Plik wynikowy'
      end
      object Label19: TLabel
        Left = 8
        Top = 16
        Width = 17
        Height = 13
        Caption = 'NIP'
      end
      object Label20: TLabel
        Left = 8
        Top = 46
        Width = 20
        Height = 13
        Caption = 'Imie'
      end
      object Label21: TLabel
        Left = 8
        Top = 80
        Width = 44
        Height = 13
        Caption = 'Nazwisko'
      end
      object Label22: TLabel
        Left = 8
        Top = 112
        Width = 73
        Height = 13
        Caption = 'Data urodzenia'
      end
      object Label23: TLabel
        Left = 8
        Top = 144
        Width = 83
        Height = 13
        Caption = 'Kwota przychodu'
      end
      object SpeedButton5: TSpeedButton
        Tag = 11
        Left = 656
        Top = 175
        Width = 23
        Height = 22
        Anchors = [akTop, akRight]
        Caption = '...'
        OnClick = SBFileNameEditJPKRSAProdClick
      end
      object SpeedButton6: TSpeedButton
        Tag = 12
        Left = 656
        Top = 216
        Width = 23
        Height = 22
        Anchors = [akTop, akRight]
        Caption = '...'
        OnClick = SBFileNameEditJPKRSAProdClick
      end
      object FileNameEditEDPAWyj: TEdit
        Left = 112
        Top = 217
        Width = 538
        Height = 21
        Anchors = [akLeft, akTop, akRight]
        TabOrder = 0
      end
      object FileNameEditEDPAWej: TEdit
        Left = 112
        Top = 176
        Width = 538
        Height = 21
        Anchors = [akLeft, akTop, akRight]
        TabOrder = 1
      end
      object ButtonEdekPodpiszAut: TButton
        Left = 112
        Top = 265
        Width = 75
        Height = 25
        Caption = 'Podpisz'
        TabOrder = 2
        OnClick = ButtonEdekPodpiszAutClick
      end
      object EditEDPNIP: TEdit
        Left = 112
        Top = 16
        Width = 200
        Height = 21
        TabOrder = 3
      end
      object EditEDPImie: TEdit
        Left = 112
        Top = 48
        Width = 200
        Height = 21
        TabOrder = 4
      end
      object EditEDPNazwisko: TEdit
        Left = 112
        Top = 80
        Width = 200
        Height = 21
        TabOrder = 5
      end
      object DateTimePickerEDPDataU: TDateTimePicker
        Left = 112
        Top = 112
        Width = 83
        Height = 21
        Date = 45117.890734849530000000
        Time = 45117.890734849530000000
        MaxDate = 2958465.000000000000000000
        MinDate = -53780.000000000000000000
        TabOrder = 6
      end
      object FloatSpinEditEDPKwota: TEdit
        Left = 112
        Top = 144
        Width = 202
        Height = 21
        TabOrder = 7
        Text = '0'
      end
    end
    object TabSheetEDekBramka: TTabSheet
      Caption = 'eDeklaracja bramka'
      TabVisible = False
      DesignSize = (
        907
        646)
      object GroupBox1: TGroupBox
        Left = 8
        Top = 3
        Width = 670
        Height = 181
        Anchors = [akLeft, akTop, akRight]
        Caption = 'Wyslij podpisana eDeklaracje'
        TabOrder = 0
        DesignSize = (
          670
          181)
        object Label27: TLabel
          Left = 16
          Top = 19
          Width = 63
          Height = 13
          Caption = 'Plik deklaracji'
        end
        object Label28: TLabel
          Left = 16
          Top = 45
          Width = 73
          Height = 13
          Caption = 'Rodzaj podpisu'
        end
        object Label29: TLabel
          Left = 16
          Top = 80
          Width = 35
          Height = 13
          Caption = 'Bramka'
        end
        object SpeedButton1: TSpeedButton
          Tag = 7
          Left = 644
          Top = 17
          Width = 23
          Height = 22
          Anchors = [akTop, akRight]
          Caption = '...'
          OnClick = SBFileNameEditJPKRSAProdClick
        end
        object FileNameEditEDBPlikWej: TEdit
          Left = 112
          Top = 17
          Width = 526
          Height = 25
          Anchors = [akLeft, akTop, akRight]
          TabOrder = 0
        end
        object ComboBoxEDBRodzPodp: TComboBox
          Left = 112
          Top = 41
          Width = 168
          Height = 21
          Style = csDropDownList
          ItemHeight = 13
          TabOrder = 1
          Items.Strings = (
            'Certyfikat'
            'Dane autoryzujace')
        end
        object ComboBoxEDBRodzBram: TComboBox
          Left = 112
          Top = 77
          Width = 168
          Height = 21
          Style = csDropDownList
          ItemHeight = 13
          ItemIndex = 1
          TabOrder = 2
          Text = 'Testowa'
          Items.Strings = (
            'Produkcyjna'
            'Testowa')
        end
        object ButtonEDBWyslij: TButton
          Left = 112
          Top = 112
          Width = 75
          Height = 25
          Caption = 'Wyslij'
          TabOrder = 3
          OnClick = ButtonEDBWyslijClick
        end
      end
      object GroupBox2: TGroupBox
        Left = 8
        Top = 193
        Width = 671
        Height = 167
        Anchors = [akLeft, akTop, akRight]
        Caption = 'Sprawdz status / pobierz UPO'
        TabOrder = 1
        DesignSize = (
          671
          167)
        object Label30: TLabel
          Left = 16
          Top = 24
          Width = 52
          Height = 13
          Caption = 'Numer ref.'
        end
        object Label31: TLabel
          Left = 16
          Top = 48
          Width = 35
          Height = 13
          Caption = 'Bramka'
        end
        object Label32: TLabel
          Left = 16
          Top = 80
          Width = 69
          Height = 13
          Caption = 'Zapisz UPO do'
        end
        object SpeedButton2: TSpeedButton
          Tag = 8
          Left = 645
          Top = 73
          Width = 23
          Height = 22
          Anchors = [akTop, akRight]
          Caption = '...'
          OnClick = SBFileNameEditJPKRSAProdClick
        end
        object EditEDBNrRef: TEdit
          Left = 112
          Top = 16
          Width = 542
          Height = 25
          Anchors = [akLeft, akTop, akRight]
          TabOrder = 0
        end
        object ComboBoxEDBRodzBramUPO: TComboBox
          Left = 112
          Top = 40
          Width = 168
          Height = 21
          Style = csDropDownList
          ItemHeight = 13
          ItemIndex = 1
          TabOrder = 1
          Text = 'Testowa'
          Items.Strings = (
            'Produkcyjna'
            'Testowa')
        end
        object ButtonEDBUPO: TButton
          Left = 112
          Top = 104
          Width = 184
          Height = 25
          Caption = 'Sprawdz status / pobierz UPO'
          TabOrder = 2
          OnClick = ButtonEDBUPOClick
        end
        object FileNameEditEDBPlikWyj: TEdit
          Left = 112
          Top = 72
          Width = 526
          Height = 25
          Anchors = [akLeft, akTop, akRight]
          TabOrder = 3
          Text = 'upo.xml'
        end
      end
    end
    object TabSheetJPKPodpisCert: TTabSheet
      Caption = 'JPK podpis certyfikatem'
      TabVisible = False
      DesignSize = (
        907
        646)
      object Label35: TLabel
        Left = 21
        Top = 19
        Width = 48
        Height = 13
        Caption = 'Certyfikat'
      end
      object Label36: TLabel
        Left = 8
        Top = 64
        Width = 67
        Height = 13
        Caption = 'Plik wejsciowy'
      end
      object Label37: TLabel
        Left = 8
        Top = 168
        Width = 162
        Height = 13
        Caption = 'Plik wynikowy (zaszyfrowany ZIP)'
      end
      object Label38: TLabel
        Left = 8
        Top = 208
        Width = 125
        Height = 13
        Caption = 'Plik wynikowy (InitUpload)'
      end
      object Label39: TLabel
        Left = 8
        Top = 107
        Width = 35
        Height = 13
        Caption = 'Bramka'
      end
      object SpeedButton7: TSpeedButton
        Tag = 13
        Left = 663
        Top = 63
        Width = 23
        Height = 22
        Anchors = [akTop, akRight]
        Caption = '...'
        OnClick = SBFileNameEditJPKRSAProdClick
      end
      object SpeedButton8: TSpeedButton
        Tag = 14
        Left = 663
        Top = 168
        Width = 23
        Height = 22
        Anchors = [akTop, akRight]
        Caption = '...'
        OnClick = SBFileNameEditJPKRSAProdClick
      end
      object SpeedButton9: TSpeedButton
        Tag = 15
        Left = 663
        Top = 208
        Width = 23
        Height = 22
        Anchors = [akTop, akRight]
        Caption = '...'
        OnClick = SBFileNameEditJPKRSAProdClick
      end
      object ComboBoxJPKCert: TComboBox
        Left = 94
        Top = 16
        Width = 584
        Height = 21
        Style = csDropDownList
        Anchors = [akLeft, akTop, akRight]
        ItemHeight = 0
        TabOrder = 0
      end
      object FileNameEditJPKPCWej: TEdit
        Left = 198
        Top = 63
        Width = 459
        Height = 21
        Anchors = [akLeft, akTop, akRight]
        TabOrder = 1
      end
      object FileNameEditJPKPCEnc: TEdit
        Left = 198
        Top = 168
        Width = 459
        Height = 21
        Anchors = [akLeft, akTop, akRight]
        TabOrder = 2
      end
      object ButtonJPKPodpiszCert: TButton
        Left = 198
        Top = 248
        Width = 75
        Height = 25
        Caption = 'Podpisz'
        TabOrder = 3
        OnClick = ButtonJPKPodpiszCertClick
      end
      object FileNameEditJPKPCInitUpload: TEdit
        Left = 198
        Top = 208
        Width = 459
        Height = 21
        Anchors = [akLeft, akTop, akRight]
        TabOrder = 4
      end
      object CheckBoxJPKPCAdHoc: TCheckBox
        Left = 198
        Top = 136
        Width = 124
        Height = 19
        Caption = 'Na zadanie (AdHoc)'
        TabOrder = 5
      end
      object ComboBoxJPKPCRodzBram: TComboBox
        Left = 198
        Top = 104
        Width = 168
        Height = 21
        Style = csDropDownList
        ItemHeight = 13
        ItemIndex = 1
        TabOrder = 6
        Text = 'Testowa'
        Items.Strings = (
          'Produkcyjna'
          'Testowa')
      end
    end
    object TabSheetJPKPodpisAut: TTabSheet
      Caption = 'JPK podpis danymi aut.'
      TabVisible = False
      DesignSize = (
        907
        646)
      object Label40: TLabel
        Left = 8
        Top = 193
        Width = 67
        Height = 13
        Caption = 'Plik wejsciowy'
      end
      object Label41: TLabel
        Left = 8
        Top = 236
        Width = 35
        Height = 13
        Caption = 'Bramka'
      end
      object Label42: TLabel
        Left = 8
        Top = 297
        Width = 162
        Height = 13
        Caption = 'Plik wynikowy (zaszyfrowany ZIP)'
      end
      object Label43: TLabel
        Left = 8
        Top = 337
        Width = 125
        Height = 13
        Caption = 'Plik wynikowy (InitUpload)'
      end
      object Label44: TLabel
        Left = 8
        Top = 16
        Width = 17
        Height = 13
        Caption = 'NIP'
      end
      object Label45: TLabel
        Left = 8
        Top = 46
        Width = 20
        Height = 13
        Caption = 'Imie'
      end
      object Label46: TLabel
        Left = 8
        Top = 80
        Width = 44
        Height = 13
        Caption = 'Nazwisko'
      end
      object Label47: TLabel
        Left = 8
        Top = 112
        Width = 73
        Height = 13
        Caption = 'Data urodzenia'
      end
      object Label48: TLabel
        Left = 8
        Top = 144
        Width = 83
        Height = 13
        Caption = 'Kwota przychodu'
      end
      object SpeedButton10: TSpeedButton
        Tag = 16
        Left = 662
        Top = 192
        Width = 23
        Height = 22
        Anchors = [akTop, akRight]
        Caption = '...'
        OnClick = SBFileNameEditJPKRSAProdClick
      end
      object SpeedButton11: TSpeedButton
        Tag = 17
        Left = 662
        Top = 296
        Width = 23
        Height = 22
        Anchors = [akTop, akRight]
        Caption = '...'
        OnClick = SBFileNameEditJPKRSAProdClick
      end
      object SpeedButton12: TSpeedButton
        Tag = 18
        Left = 662
        Top = 336
        Width = 23
        Height = 22
        Anchors = [akTop, akRight]
        Caption = '...'
        OnClick = SBFileNameEditJPKRSAProdClick
      end
      object FileNameEditJPKPAWej: TEdit
        Left = 198
        Top = 192
        Width = 458
        Height = 25
        Anchors = [akLeft, akTop, akRight]
        TabOrder = 0
      end
      object ComboBoxJPKPARodzBram: TComboBox
        Left = 198
        Top = 233
        Width = 168
        Height = 21
        Style = csDropDownList
        ItemHeight = 13
        ItemIndex = 1
        TabOrder = 1
        Text = 'Testowa'
        Items.Strings = (
          'Produkcyjna'
          'Testowa')
      end
      object CheckBoxJPKPAAdHoc: TCheckBox
        Left = 198
        Top = 265
        Width = 124
        Height = 19
        Caption = 'Na zadanie (AdHoc)'
        TabOrder = 2
      end
      object FileNameEditJPKPAEnc: TEdit
        Left = 198
        Top = 297
        Width = 458
        Height = 25
        Anchors = [akLeft, akTop, akRight]
        TabOrder = 3
      end
      object FileNameEditJPKPAInitUpload: TEdit
        Left = 198
        Top = 337
        Width = 458
        Height = 25
        Anchors = [akLeft, akTop, akRight]
        TabOrder = 4
      end
      object ButtonJPKPodpiszAut: TButton
        Left = 198
        Top = 377
        Width = 75
        Height = 25
        Caption = 'Podpisz'
        TabOrder = 5
        OnClick = ButtonJPKPodpiszAutClick
      end
      object FloatSpinEditJPKPKwota: TEdit
        Left = 198
        Top = 144
        Width = 202
        Height = 25
        TabOrder = 6
        Text = '0'
      end
      object DateTimePickerJPKPDataU: TDateTimePicker
        Left = 198
        Top = 112
        Width = 83
        Height = 21
        Date = 45117.890734849530000000
        Time = 45117.890734849530000000
        MaxDate = 2958465.000000000000000000
        MinDate = -53780.000000000000000000
        TabOrder = 7
      end
      object EditJPKPNazwisko: TEdit
        Left = 198
        Top = 80
        Width = 200
        Height = 25
        TabOrder = 8
      end
      object EditJPKPImie: TEdit
        Left = 198
        Top = 48
        Width = 200
        Height = 25
        TabOrder = 9
      end
      object EditJPKPNIP: TEdit
        Left = 198
        Top = 16
        Width = 200
        Height = 25
        TabOrder = 10
      end
    end
    object TabSheetJPKBramka: TTabSheet
      Caption = 'JPK bramka'
      TabVisible = False
      DesignSize = (
        907
        646)
      object GroupBox3: TGroupBox
        Left = 5
        Top = 4
        Width = 675
        Height = 196
        Anchors = [akLeft, akTop, akRight]
        Caption = 'Wysylanie'
        TabOrder = 0
        DesignSize = (
          675
          196)
        object Label49: TLabel
          Left = 16
          Top = 25
          Width = 67
          Height = 13
          Caption = 'Plik InitUpload'
        end
        object Label50: TLabel
          Left = 16
          Top = 56
          Width = 85
          Height = 13
          Caption = 'Plik zaszyfrowany'
        end
        object Label51: TLabel
          Left = 16
          Top = 83
          Width = 35
          Height = 13
          Caption = 'Bramka'
        end
        object SpeedButton13: TSpeedButton
          Tag = 19
          Left = 642
          Top = 20
          Width = 23
          Height = 22
          Anchors = [akTop, akRight]
          Caption = '...'
          OnClick = SBFileNameEditJPKRSAProdClick
        end
        object SpeedButton14: TSpeedButton
          Tag = 20
          Left = 642
          Top = 48
          Width = 23
          Height = 22
          Anchors = [akTop, akRight]
          Caption = '...'
          OnClick = SBFileNameEditJPKRSAProdClick
        end
        object FileNameEditJPKBIU: TEdit
          Left = 120
          Top = 19
          Width = 516
          Height = 21
          Anchors = [akLeft, akTop, akRight]
          TabOrder = 0
        end
        object FileNameEditJPKBEnc: TEdit
          Left = 120
          Top = 48
          Width = 516
          Height = 21
          Anchors = [akLeft, akTop, akRight]
          TabOrder = 1
        end
        object CheckBoxJPKBCert: TCheckBox
          Left = 120
          Top = 120
          Width = 516
          Height = 19
          Caption = 
            'Zweryfikuj czy przeslany plik podpisano poprawnym certyfikatem z' +
            ' wymaganymi parametrami'
          TabOrder = 2
        end
        object ButtonJPKBWyslij: TButton
          Left = 120
          Top = 152
          Width = 75
          Height = 25
          Caption = 'Wyslij'
          TabOrder = 3
          OnClick = ButtonJPKBWyslijClick
        end
        object ComboBoxJPKBRodzBram: TComboBox
          Left = 120
          Top = 80
          Width = 168
          Height = 21
          Style = csDropDownList
          ItemHeight = 13
          ItemIndex = 1
          TabOrder = 4
          Text = 'Testowa'
          Items.Strings = (
            'Produkcyjna'
            'Testowa')
        end
      end
      object GroupBox4: TGroupBox
        Left = 5
        Top = 208
        Width = 675
        Height = 168
        Anchors = [akLeft, akTop, akRight]
        Caption = 'Sprawdz status / pobierz UPO'
        TabOrder = 1
        DesignSize = (
          675
          168)
        object Label52: TLabel
          Left = 16
          Top = 32
          Width = 52
          Height = 13
          Caption = 'Numer ref.'
        end
        object Label53: TLabel
          Left = 16
          Top = 64
          Width = 35
          Height = 13
          Caption = 'Bramka'
        end
        object Label54: TLabel
          Left = 16
          Top = 96
          Width = 69
          Height = 13
          Caption = 'Zapisz UPO do'
        end
        object SpeedButton15: TSpeedButton
          Tag = 21
          Left = 642
          Top = 88
          Width = 23
          Height = 22
          Anchors = [akTop, akRight]
          Caption = '...'
          OnClick = SBFileNameEditJPKRSAProdClick
        end
        object EditJPKBNrRef: TEdit
          Left = 112
          Top = 24
          Width = 553
          Height = 21
          Anchors = [akLeft, akTop, akRight]
          TabOrder = 0
        end
        object ComboBoxJPKBRodzBramUPO: TComboBox
          Left = 112
          Top = 56
          Width = 168
          Height = 21
          Style = csDropDownList
          ItemHeight = 13
          ItemIndex = 1
          TabOrder = 1
          Text = 'Testowa'
          Items.Strings = (
            'Produkcyjna'
            'Testowa')
        end
        object FileNameEditJPKBPlikWyj: TEdit
          Left = 112
          Top = 88
          Width = 527
          Height = 21
          Anchors = [akLeft, akTop, akRight]
          TabOrder = 2
          Text = 'upo.xml'
        end
        object ButtonJPKBUPO: TButton
          Left = 112
          Top = 120
          Width = 184
          Height = 25
          Caption = 'Sprawdz status / pobierz UPO'
          TabOrder = 3
          OnClick = ButtonJPKBUPOClick
        end
      end
    end
    object TabSheetXMLVer: TTabSheet
      Caption = 'Weryfikacja / Transformacja XML'
      ImageIndex = 14
      TabVisible = False
      object RadioGroupXMLVal: TRadioGroup
        Left = 0
        Top = 0
        Width = 907
        Height = 47
        Align = alTop
        Caption = 'Rodzaj sterownika'
        Columns = 2
        ItemIndex = 0
        Items.Strings = (
          'MSXML'
          'LibXML2')
        TabOrder = 0
      end
      object GroupBoxLibXML2Par: TGroupBox
        Left = 0
        Top = 47
        Width = 907
        Height = 86
        Align = alTop
        Caption = 'Parametry LibXML2'
        TabOrder = 1
        DesignSize = (
          907
          86)
        object Label132: TLabel
          Left = 8
          Top = 55
          Width = 275
          Height = 13
          Caption = 'Katalog przechowywania pobranych plik'#243'w zewnetrznych'
        end
        object SpeedButton29: TSpeedButton
          Tag = 35
          Left = 877
          Top = 48
          Width = 23
          Height = 22
          Anchors = [akTop, akRight]
          Caption = '...'
          OnClick = SBFileNameEditJPKRSAProdClick
        end
        object CheckBoxLibXML2Cache: TCheckBox
          Left = 8
          Top = 24
          Width = 255
          Height = 19
          Caption = 'Przechowuj lokalnie zewn'#281'trzne pliki (cache) '
          Checked = True
          State = cbChecked
          TabOrder = 0
        end
        object DirectoryEditLibXML2Cache: TEdit
          Left = 320
          Top = 51
          Width = 553
          Height = 21
          Anchors = [akLeft, akTop, akRight]
          TabOrder = 1
          Text = 'cache\'
        end
      end
      object GroupBox25: TGroupBox
        Left = 0
        Top = 133
        Width = 907
        Height = 92
        Align = alTop
        Caption = 'Walidacja XML (deklaracja/JPK/FA)'
        TabOrder = 2
        DesignSize = (
          907
          92)
        object Label127: TLabel
          Left = 8
          Top = 28
          Width = 37
          Height = 13
          Caption = 'Plik XML'
        end
        object SpeedButton30: TSpeedButton
          Tag = 36
          Left = 877
          Top = 22
          Width = 23
          Height = 22
          Anchors = [akTop, akRight]
          Caption = '...'
          OnClick = SBFileNameEditJPKRSAProdClick
        end
        object FileNameEditXMLVer: TEdit
          Left = 62
          Top = 24
          Width = 811
          Height = 21
          Anchors = [akLeft, akTop, akRight]
          TabOrder = 0
        end
        object ButtonXMLVer: TButton
          Left = 821
          Top = 55
          Width = 73
          Height = 25
          Anchors = [akTop, akRight]
          Caption = 'Weryfkuj'
          TabOrder = 1
          OnClick = ButtonXMLVerClick
        end
        object ButtonXMLVerAdd: TButton
          Left = 712
          Top = 55
          Width = 101
          Height = 25
          Anchors = [akTop, akRight]
          Caption = 'Dodaj scheme'
          TabOrder = 2
          OnClick = ButtonXMLVerAddClick
        end
      end
      object GroupBox26: TGroupBox
        Left = 0
        Top = 225
        Width = 907
        Height = 123
        Align = alTop
        Caption = 'Transformacja'
        TabOrder = 3
        DesignSize = (
          907
          123)
        object Label128: TLabel
          Left = 8
          Top = 28
          Width = 37
          Height = 13
          Caption = 'Plik XML'
        end
        object Label129: TLabel
          Left = 8
          Top = 59
          Width = 94
          Height = 13
          Caption = 'Plik wynikowy HTML'
        end
        object SpeedButton31: TSpeedButton
          Tag = 37
          Left = 877
          Top = 21
          Width = 23
          Height = 22
          Anchors = [akTop, akRight]
          Caption = '...'
          OnClick = SBFileNameEditJPKRSAProdClick
        end
        object SpeedButton32: TSpeedButton
          Tag = 38
          Left = 877
          Top = 53
          Width = 23
          Height = 22
          Anchors = [akTop, akRight]
          Caption = '...'
          OnClick = SBFileNameEditJPKRSAProdClick
        end
        object FileNameEditXMLTransSrc: TEdit
          Left = 62
          Top = 24
          Width = 811
          Height = 21
          Anchors = [akLeft, akTop, akRight]
          TabOrder = 0
        end
        object FileNameEditXMLTransDst: TEdit
          Left = 126
          Top = 55
          Width = 747
          Height = 21
          Anchors = [akLeft, akTop, akRight]
          TabOrder = 1
        end
        object ButtonXMLTrans: TButton
          Left = 822
          Top = 86
          Width = 72
          Height = 25
          Anchors = [akTop, akRight]
          Caption = 'Wykonaj'
          TabOrder = 2
          OnClick = ButtonXMLTransClick
        end
        object CheckBoxXMLTransOpen: TCheckBox
          Left = 8
          Top = 89
          Width = 126
          Height = 19
          Caption = 'Otw'#243'rz po konwersji'
          Checked = True
          State = cbChecked
          TabOrder = 3
        end
        object ButtonXMLTransAdd: TButton
          Left = 714
          Top = 86
          Width = 100
          Height = 25
          Anchors = [akTop, akRight]
          Caption = 'Dodaj szablon'
          TabOrder = 4
          OnClick = ButtonXMLTransAddClick
        end
      end
    end
  end
  object Panel5: TPanel
    Left = 0
    Top = 679
    Width = 915
    Height = 107
    Align = alBottom
    Caption = 'Panel5'
    TabOrder = 1
    object Splitter2: TSplitter
      Left = 215
      Top = 1
      Width = 2
      Height = 105
    end
    object Panel6: TPanel
      Left = 1
      Top = 1
      Width = 214
      Height = 105
      Align = alLeft
      Caption = 'Panel6'
      TabOrder = 0
      DesignSize = (
        214
        105)
      object ListViewObj: TListView
        Left = 2
        Top = 26
        Width = 208
        Height = 76
        Anchors = [akLeft, akTop, akRight, akBottom]
        Columns = <
          item
            Caption = 'Obiekt'
            Width = 382
          end>
        HideSelection = False
        TabOrder = 0
        ViewStyle = vsReport
        OnDblClick = ButtonObjShowClick
      end
      object ButtonObjShow: TButton
        Left = 6
        Top = 6
        Width = 57
        Height = 19
        Caption = 'Pokaz'
        TabOrder = 1
        OnClick = ButtonObjShowClick
      end
      object ButtonObjClea: TButton
        Left = 67
        Top = 6
        Width = 58
        Height = 19
        Caption = 'Czysc'
        TabOrder = 2
        OnClick = ButtonObjCleaClick
      end
      object ButtonObjCount: TButton
        Left = 128
        Top = 6
        Width = 58
        Height = 19
        Caption = 'Ilosc obj.'
        TabOrder = 3
        OnClick = ButtonObjCountClick
      end
    end
    object MemoLog: TMemo
      Left = 217
      Top = 1
      Width = 697
      Height = 105
      Align = alClient
      Lines.Strings = (
        'MemoLog')
      TabOrder = 1
      WordWrap = False
    end
  end
  object OpenDialog1: TOpenDialog
    Options = [ofHideReadOnly, ofNoChangeDir, ofEnableSizing]
    Left = 240
    Top = 312
  end
  object SaveDialog1: TSaveDialog
    Options = [ofHideReadOnly, ofNoChangeDir, ofEnableSizing]
    Left = 272
    Top = 312
  end
end
