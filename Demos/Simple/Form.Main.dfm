object MainForm: TMainForm
  Left = 0
  Top = 0
  ActiveControl = MemoNote
  Caption = 'TButtonBar Demo'
  ClientHeight = 620
  ClientWidth = 1000
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -12
  Font.Name = 'Segoe UI'
  Font.Style = []
  Position = poScreenCenter
  ShowHint = True
  OnCreate = FormCreate
  OnDestroy = FormDestroy
  TextHeight = 15
  object BevelMain: TBevel
    Left = 0
    Top = 56
    Width = 1000
    Height = 2
    Align = alTop
    Shape = bsTopLine
  end
  object ButtonBarMain: TButtonBar
    Left = 0
    Top = 0
    Width = 1000
    Height = 56
    ButtonSize = 16
    ParentFont = True
    TabOrder = 0
    Defaults.ButtonSize = 56
    Images = VirtualImageList
    Items = <
      item
        Action = ActionNew
        Caption = '&New'
        Dropdown.Hint = 'New note from a template'
        Dropdown.Visible = True
        DropdownMenu = PopupMenuNew
        Hint = 'New note|Create an empty note'
        ImageIndex = 0
        Name = 'New'
        OnClick = ActionNewExecute
      end
      item
        Action = ActionSave
        Caption = '&Save'
        Hint = 'Save|Save the changes of the note'
        ImageIndex = 1
        Name = 'Save'
        OnClick = ActionSaveExecute
      end
      item
        Style = stDivider
      end
      item
        Action = ActionCut
        Caption = 'Cu&t'
        Hint = 'Cut|Move the selection to the clipboard'
        ImageIndex = 2
        Name = 'Cut'
      end
      item
        Action = ActionCopy
        Caption = '&Copy'
        Hint = 'Copy|Copy the selection to the clipboard'
        ImageIndex = 3
        Name = 'Copy'
      end
      item
        Action = ActionPaste
        Caption = '&Paste'
        Hint = 'Paste|Insert the contents of the clipboard'
        ImageIndex = 4
        Name = 'Paste'
      end
      item
        Action = ActionUndo
        Caption = '&Undo'
        Hint = 'Undo|Revert the last change'
        ImageIndex = 5
        Name = 'Undo'
      end
      item
        Style = stDivider
      end
      item
        Action = ActionBold
        AllowAllUp = True
        Caption = '&Bold'
        GroupIndex = 1
        Hint = 'Bold|Make the text of the note bold'
        ImageIndex = 6
        Name = 'Bold'
        OnClick = ActionFontStyleExecute
      end
      item
        Action = ActionItalic
        AllowAllUp = True
        Caption = '&Italic'
        GroupIndex = 2
        Hint = 'Italic|Make the text of the note italic'
        ImageIndex = 7
        Name = 'Italic'
        OnClick = ActionFontStyleExecute
      end
      item
        Action = ActionUnderline
        AllowAllUp = True
        Caption = 'Un&derline'
        GroupIndex = 3
        Hint = 'Underline|Underline the text of the note'
        ImageIndex = 8
        Name = 'Underline'
        OnClick = ActionFontStyleExecute
      end
      item
        Style = stDivider
      end
      item
        Action = ActionAlignLeft
        Caption = '&Left'
        Checked = True
        GroupIndex = 4
        Hint = 'Align left|Align the text of the note to the left'
        ImageIndex = 9
        Name = 'AlignLeft'
        OnClick = ActionAlignExecute
      end
      item
        Action = ActionAlignCenter
        Caption = 'C&enter'
        GroupIndex = 4
        Hint = 'Center|Center the text of the note'
        ImageIndex = 10
        Name = 'AlignCenter'
        OnClick = ActionAlignExecute
      end
      item
        Action = ActionAlignRight
        Caption = '&Right'
        GroupIndex = 4
        Hint = 'Align right|Align the text of the note to the right'
        ImageIndex = 11
        Name = 'AlignRight'
        OnClick = ActionAlignExecute
      end
      item
        Style = stDivider
      end
      item
        Caption = 'Size'
        Dropdown.Visible = True
        DropdownMenu = PopupMenuSize
        Hint = 'Font size|Choose the font size of the note'
        ImageIndex = 12
        Name = 'Size'
      end
      item
        Style = stDivider
      end
      item
        Caption = 'Inbox'
        Counter.Colors.Other = clCrimson
        Counter.Value = 3
        Counter.Visible = True
        Hint = 'Inbox|Mark all mail as read'
        ImageIndex = 13
        Name = 'Inbox'
        OnClick = ItemInboxClick
        OnCounterChanged = ItemInboxCounterChanged
      end>
    Options = [opFormatCaptions, opIgnoreFocus, opShowCaptions, opShowHints]
  end
  object PanelNotes: TPanel
    Left = 0
    Top = 58
    Width = 190
    Height = 543
    Align = alLeft
    BevelOuter = bvNone
    TabOrder = 1
    object LabelNotes: TLabel
      AlignWithMargins = True
      Left = 12
      Top = 12
      Width = 166
      Height = 15
      Margins.Left = 12
      Margins.Top = 12
      Margins.Right = 12
      Margins.Bottom = 8
      Align = alTop
      Caption = 'Notes'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -12
      Font.Name = 'Segoe UI'
      Font.Style = [fsBold]
      ParentFont = False
    end
    object ButtonBarNotes: TButtonBar
      Left = 0
      Top = 35
      Width = 190
      Height = 508
      Align = alClient
      ButtonSize = 16
      Orientation = soVertical
      ParentFont = True
      TabOrder = 0
      Defaults.ButtonSize = 36
      Images = VirtualImageList
      Items = <
        item
          Caption = 'Welcome'
          GroupIndex = 1
          ImageIndex = 15
          Layout = blGlyphLeft
          OnClick = NoteItemClick
        end
        item
          Caption = 'Options'
          GroupIndex = 1
          ImageIndex = 15
          Layout = blGlyphLeft
          OnClick = NoteItemClick
          Tag = 1
        end
        item
          Caption = 'Notes list'
          GroupIndex = 1
          ImageIndex = 15
          Layout = blGlyphLeft
          OnClick = NoteItemClick
          Tag = 2
        end>
      Options = [opIgnoreFocus, opShowCaptions, opShowHints]
    end
  end
  object PanelOptions: TPanel
    Left = 750
    Top = 58
    Width = 250
    Height = 543
    Align = alRight
    BevelOuter = bvNone
    DoubleBuffered = True
    ParentDoubleBuffered = False
    TabOrder = 3
    object LabelMainBar: TLabel
      Left = 16
      Top = 12
      Width = 48
      Height = 15
      Caption = 'Main bar'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -12
      Font.Name = 'Segoe UI'
      Font.Style = [fsBold]
      ParentFont = False
    end
    object LabelButtonSize: TLabel
      Left = 16
      Top = 88
      Width = 58
      Height = 15
      Caption = 'Button size'
    end
    object LabelGroups: TLabel
      Left = 16
      Top = 152
      Width = 80
      Height = 15
      Caption = 'Button groups'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -12
      Font.Name = 'Segoe UI'
      Font.Style = [fsBold]
      ParentFont = False
    end
    object LabelCounter: TLabel
      Left = 16
      Top = 262
      Width = 45
      Height = 15
      Caption = 'Counter'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -12
      Font.Name = 'Segoe UI'
      Font.Style = [fsBold]
      ParentFont = False
    end
    object LabelStyle: TLabel
      Left = 16
      Top = 332
      Width = 28
      Height = 15
      Caption = 'Style'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -12
      Font.Name = 'Segoe UI'
      Font.Style = [fsBold]
      ParentFont = False
    end
    object LabelTips: TLabel
      Left = 16
      Top = 400
      Width = 218
      Height = 60
      AutoSize = False
      Caption = 
        'Make the window narrow to scroll the main bar. Hide a button gro' +
        'up and its divider is hidden as well.'
      WordWrap = True
    end
    object CheckBoxShowCaptions: TCheckBox
      Left = 16
      Top = 36
      Width = 218
      Height = 17
      Caption = ' Show captions'
      Checked = True
      State = cbChecked
      TabOrder = 0
      OnClick = CheckBoxOptionClick
    end
    object CheckBoxShowHints: TCheckBox
      Left = 16
      Top = 60
      Width = 218
      Height = 17
      Caption = ' Show hints'
      Checked = True
      State = cbChecked
      TabOrder = 1
      OnClick = CheckBoxOptionClick
    end
    object TrackBarButtonSize: TTrackBar
      Left = 8
      Top = 108
      Width = 234
      Height = 30
      Max = 64
      Min = 32
      Position = 40
      ShowSelRange = False
      TabOrder = 2
      TickStyle = tsNone
      OnChange = TrackBarButtonSizeChange
    end
    object CheckBoxShowClipboard: TCheckBox
      Left = 16
      Top = 176
      Width = 218
      Height = 17
      Caption = ' Clipboard'
      Checked = True
      State = cbChecked
      TabOrder = 3
      OnClick = CheckBoxGroupClick
    end
    object CheckBoxShowFormat: TCheckBox
      Left = 16
      Top = 200
      Width = 218
      Height = 17
      Caption = ' Format'
      Checked = True
      State = cbChecked
      TabOrder = 4
      OnClick = CheckBoxGroupClick
    end
    object CheckBoxShowAlignment: TCheckBox
      Left = 16
      Top = 224
      Width = 218
      Height = 17
      Caption = ' Alignment'
      Checked = True
      State = cbChecked
      TabOrder = 5
      OnClick = CheckBoxGroupClick
    end
    object ButtonReceiveMail: TButton
      Left = 16
      Top = 286
      Width = 218
      Height = 27
      Caption = 'Receive mail'
      TabOrder = 6
      OnClick = ButtonReceiveMailClick
    end
    object ComboBoxStyle: TComboBox
      Left = 16
      Top = 356
      Width = 218
      Height = 23
      Style = csDropDownList
      Sorted = True
      TabOrder = 7
      OnChange = ComboBoxStyleChange
    end
  end
  object MemoNote: TMemo
    Left = 190
    Top = 58
    Width = 560
    Height = 543
    Align = alClient
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -15
    Font.Name = 'Segoe UI'
    Font.Style = []
    ParentFont = False
    ScrollBars = ssVertical
    TabOrder = 2
    OnChange = MemoNoteChange
  end
  object StatusBar: TStatusBar
    Left = 0
    Top = 601
    Width = 1000
    Height = 19
    AutoHint = True
    Panels = <
      item
        Width = 480
      end
      item
        Width = 50
      end>
  end
  object ImageCollection: TImageCollection
    Images = <>
    Left = 256
    Top = 136
  end
  object VirtualImageList: TVirtualImageList
    Images = <>
    ImageCollection = ImageCollection
    Width = 24
    Height = 24
    Left = 256
    Top = 200
  end
  object ActionList: TActionList
    Left = 336
    Top = 136
    object ActionNew: TAction
      Caption = '&New'
      Hint = 'New note|Create an empty note'
      ImageIndex = 0
      ShortCut = 16462
      OnExecute = ActionNewExecute
    end
    object ActionSave: TAction
      Caption = '&Save'
      Hint = 'Save|Save the changes of the note'
      ImageIndex = 1
      ShortCut = 16467
      OnExecute = ActionSaveExecute
      OnUpdate = ActionSaveUpdate
    end
    object ActionCut: TEditCut
      Category = 'Clipboard'
      Caption = 'Cu&t'
      Hint = 'Cut|Move the selection to the clipboard'
      ImageIndex = 2
      ShortCut = 16472
    end
    object ActionCopy: TEditCopy
      Category = 'Clipboard'
      Caption = '&Copy'
      Hint = 'Copy|Copy the selection to the clipboard'
      ImageIndex = 3
      ShortCut = 16451
    end
    object ActionPaste: TEditPaste
      Category = 'Clipboard'
      Caption = '&Paste'
      Hint = 'Paste|Insert the contents of the clipboard'
      ImageIndex = 4
      ShortCut = 16470
    end
    object ActionUndo: TEditUndo
      Category = 'Clipboard'
      Caption = '&Undo'
      Hint = 'Undo|Revert the last change'
      ImageIndex = 5
      ShortCut = 16474
    end
    object ActionBold: TAction
      Category = 'Format'
      Caption = '&Bold'
      GroupIndex = 1
      Hint = 'Bold|Make the text of the note bold'
      ImageIndex = 6
      ShortCut = 16450
      OnExecute = ActionFontStyleExecute
    end
    object ActionItalic: TAction
      Tag = 1
      Category = 'Format'
      Caption = '&Italic'
      GroupIndex = 2
      Hint = 'Italic|Make the text of the note italic'
      ImageIndex = 7
      ShortCut = 16457
      OnExecute = ActionFontStyleExecute
    end
    object ActionUnderline: TAction
      Tag = 2
      Category = 'Format'
      Caption = 'Un&derline'
      GroupIndex = 3
      Hint = 'Underline|Underline the text of the note'
      ImageIndex = 8
      ShortCut = 16469
      OnExecute = ActionFontStyleExecute
    end
    object ActionAlignLeft: TAction
      Category = 'Alignment'
      Caption = '&Left'
      Checked = True
      GroupIndex = 4
      Hint = 'Align left|Align the text of the note to the left'
      ImageIndex = 9
      OnExecute = ActionAlignExecute
    end
    object ActionAlignCenter: TAction
      Tag = 2
      Category = 'Alignment'
      Caption = 'C&enter'
      GroupIndex = 4
      Hint = 'Center|Center the text of the note'
      ImageIndex = 10
      OnExecute = ActionAlignExecute
    end
    object ActionAlignRight: TAction
      Tag = 1
      Category = 'Alignment'
      Caption = '&Right'
      GroupIndex = 4
      Hint = 'Align right|Align the text of the note to the right'
      ImageIndex = 11
      OnExecute = ActionAlignExecute
    end
  end
  object PopupMenuNew: TPopupMenu
    Left = 416
    Top = 136
    object MenuItemMeetingNotes: TMenuItem
      Caption = 'Meeting notes'
      OnClick = MenuItemTemplateClick
    end
    object MenuItemTodoList: TMenuItem
      Tag = 1
      Caption = 'To-do list'
      OnClick = MenuItemTemplateClick
    end
    object MenuItemPackingList: TMenuItem
      Tag = 2
      Caption = 'Packing list'
      OnClick = MenuItemTemplateClick
    end
  end
  object PopupMenuSize: TPopupMenu
    Left = 504
    Top = 136
    object MenuItemSize9: TMenuItem
      Tag = 9
      AutoCheck = True
      Caption = '9 pt'
      RadioItem = True
      OnClick = MenuItemSizeClick
    end
    object MenuItemSize11: TMenuItem
      Tag = 11
      AutoCheck = True
      Caption = '11 pt'
      Checked = True
      RadioItem = True
      OnClick = MenuItemSizeClick
    end
    object MenuItemSize14: TMenuItem
      Tag = 14
      AutoCheck = True
      Caption = '14 pt'
      RadioItem = True
      OnClick = MenuItemSizeClick
    end
    object MenuItemSize18: TMenuItem
      Tag = 18
      AutoCheck = True
      Caption = '18 pt'
      RadioItem = True
      OnClick = MenuItemSizeClick
    end
  end
end
