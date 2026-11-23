unit Form.Main;

interface

uses
  Winapi.Messages, Winapi.Windows, System.Actions, System.Classes, System.SysUtils, System.Types, System.UITypes, Vcl.ActnList, Vcl.Buttons,
  Vcl.ComCtrls, Vcl.Controls, Vcl.ExtCtrls, Vcl.Forms, Vcl.Graphics, Vcl.ImageCollection, Vcl.Menus, Vcl.StdActns, Vcl.StdCtrls,
  Vcl.VirtualImageList, ButtonBar.Control, System.ImageList, Vcl.ImgList, Vcl.BaseImageCollection;

type
  TMainForm = class(TForm)
    ActionAlignCenter: TAction;
    ActionAlignLeft: TAction;
    ActionAlignRight: TAction;
    ActionBold: TAction;
    ActionCopy: TEditCopy;
    ActionCut: TEditCut;
    ActionItalic: TAction;
    ActionList: TActionList;
    ActionNew: TAction;
    ActionPaste: TEditPaste;
    ActionSave: TAction;
    ActionUnderline: TAction;
    ActionUndo: TEditUndo;
    BevelMain: TBevel;
    ButtonBarMain: TButtonBar;
    ButtonBarNotes: TButtonBar;
    ButtonReceiveMail: TButton;
    CheckBoxShowAlignment: TCheckBox;
    CheckBoxShowCaptions: TCheckBox;
    CheckBoxShowClipboard: TCheckBox;
    CheckBoxShowFormat: TCheckBox;
    CheckBoxShowHints: TCheckBox;
    ComboBoxStyle: TComboBox;
    ImageCollection: TImageCollection;
    LabelButtonSize: TLabel;
    LabelCounter: TLabel;
    LabelGroups: TLabel;
    LabelMainBar: TLabel;
    LabelNotes: TLabel;
    LabelStyle: TLabel;
    LabelTips: TLabel;
    MemoNote: TMemo;
    MenuItemMeetingNotes: TMenuItem;
    MenuItemPackingList: TMenuItem;
    MenuItemSize11: TMenuItem;
    MenuItemSize14: TMenuItem;
    MenuItemSize18: TMenuItem;
    MenuItemSize9: TMenuItem;
    MenuItemTodoList: TMenuItem;
    PanelNotes: TPanel;
    PanelOptions: TPanel;
    PopupMenuNew: TPopupMenu;
    PopupMenuSize: TPopupMenu;
    StatusBar: TStatusBar;
    TrackBarButtonSize: TTrackBar;
    VirtualImageList: TVirtualImageList;
    procedure ActionAlignExecute(Sender: TObject);
    procedure ActionFontStyleExecute(Sender: TObject);
    procedure ActionNewExecute(Sender: TObject);
    procedure ActionSaveExecute(Sender: TObject);
    procedure ActionSaveUpdate(Sender: TObject);
    procedure ButtonReceiveMailClick(Sender: TObject);
    procedure CheckBoxGroupClick(Sender: TObject);
    procedure CheckBoxOptionClick(Sender: TObject);
    procedure ComboBoxStyleChange(Sender: TObject);
    procedure FormCreate(Sender: TObject);
    procedure FormDestroy(Sender: TObject);
    procedure ItemInboxClick(Sender: TObject);
    procedure ItemInboxCounterChanged(Sender: TButtonBarCollectionItem; const ACounter: Integer;
      var AImageIndex: System.UITypes.TImageIndex);
    procedure MemoNoteChange(Sender: TObject);
    procedure MenuItemSizeClick(Sender: TObject);
    procedure MenuItemTemplateClick(Sender: TObject);
    procedure NoteItemClick(Sender: TObject);
    procedure TrackBarButtonSizeChange(Sender: TObject);
  strict private
    FNoteIndex: Integer;
    FNoteTexts: TStringList;
    function IconFontName: string;
    procedure AddNote(const ATitle: string; const AText: string);
    procedure CMStyleChanged(var AMessage: TMessage); message CM_STYLECHANGED;
    procedure CreateIcons;
    procedure SelectNote(const AIndex: Integer);
    procedure SetCategoryVisible(const ACategory: string; const AVisible: Boolean);
    procedure SetStatus(const AText: string);
    procedure UpdateMainBarSize;
  end;

var
  MainForm: TMainForm;

implementation

{$R *.dfm}

uses
  System.TypInfo, Vcl.Themes;

type
  TDemoIcon = (diNew, diSave, diCut, diCopy, diPaste, diUndo, diBold, diItalic, diUnderline, diAlignLeft, diAlignCenter, diAlignRight,
    diFontSize, diMail, diMailRead, diNote, diNoteEdited);

const
  CAPTION_HEIGHT = 16;
  CATEGORY_ALIGNMENT = 'Alignment';
  CATEGORY_CLIPBOARD = 'Clipboard';
  CATEGORY_FORMAT = 'Format';
  ICON_FONT_WINDOWS_10 = 'Segoe MDL2 Assets';
  ICON_FONT_WINDOWS_11 = 'Segoe Fluent Icons';
  ICON_GLYPHS: array [TDemoIcon] of Char = (#$E8A5, #$E74E, #$E8C6, #$E8C8, #$E77F, #$E7A7, #$E8DD, #$E8DB, #$E8DC, #$E8E4, #$E8E3,
    #$E8E2, #$E8E9, #$E715, #$E8C3, #$E70B, #$E70F);
  ICON_SIZES: array [0..3] of Integer = (24, 30, 36, 48);
  ITEM_NAME_INBOX = 'Inbox';
  NOTES_GROUP_INDEX = 1;
  STATUS_PANEL_INDEX = 1;

  NOTE_TEXTS: array [0..2] of string = (
    '''
    Every bar in this window is a TButtonBar. The main bar and the first notes in the list are designed in the form file.

    Things to try in the main bar:

    - New is a split button. Click it for an empty note or open its arrow for a template.
    - Size is a menu button. The whole button opens the menu.
    - Bold, Italic and Underline are toggle buttons. Left, Center and Right form a radio group.
    - Cut, Copy, Paste and Undo are standard actions. They follow the focus and the selection of this editor.
    - Save is enabled by its action when the note has changes.
    - Inbox shows a counter. Receive mail on the right, then click Inbox to mark everything as read.
    - Hover a button for its hint and shortcut. The long hint is shown in the status bar.
    ''',
    '''
    The panel on the right changes the main bar while the program runs.

    - Show captions and Show hints switch the options opShowCaptions and opShowHints.
    - Button size sets Defaults.ButtonSize.
    - Hiding a group of buttons hides the divider next to it as well.
    - Make the window narrow and the bar scrolls.
    - The bars follow the selected VCL style.
    ''',
    '''
    This list is a vertical TButtonBar with the items in one radio group.

    New adds an item in code with Items.Add between Items.BeginUpdate and Items.EndUpdate.

    A note with unsaved changes shows a pencil. Type something here and the icon of this note changes. Save restores it.
    ''');

  TEMPLATE_TEXTS: array [0..2] of string = (
    '''
    Date:
    Attendees:

    Agenda

    1.
    2.

    Decisions

    -

    Action items

    -
    ''',
    '''
    [ ] First task
    [ ] Second task
    [ ] Third task
    ''',
    '''
    Documents

    - Passport
    - Tickets

    Clothes

    -

    Electronics

    - Phone charger
    ''');

resourcestring
  NewNoteTitle = 'Note %d';
  StatusMailRead = 'All mail marked as read';
  StatusMailReceived = 'Unread mail: %d';
  StatusNoteCreated = 'Created "%s"';
  StatusNoteSaved = 'Saved "%s"';

function CreateGlyphBitmap(const AFontName: string; const AGlyph: Char; const ASize: Integer; const AColor: TColor): TBitmap;
var
  LColumn, LRow: Integer;
  LExtent: TSize;
  LPixel: PRGBQuad;
begin
  Result := TBitmap.Create;
  try
    Result.PixelFormat := pf32bit;
    Result.SetSize(ASize, ASize);
    Result.Canvas.Brush.Color := clBlack;
    Result.Canvas.Font.Color := clWhite;
    Result.Canvas.Font.Height := -ASize;
    Result.Canvas.Font.Name := AFontName;
    Result.Canvas.Font.Quality := fqAntialiased;

    LExtent := Result.Canvas.TextExtent(AGlyph);

    Result.Canvas.FillRect(Rect(0, 0, ASize, ASize));
    Result.Canvas.TextOut((ASize - LExtent.cx) div 2, (ASize - LExtent.cy) div 2, AGlyph);

    for LRow := 0 to ASize - 1 do
    begin
      LPixel := Result.ScanLine[LRow];

      for LColumn := 0 to ASize - 1 do
      begin
        LPixel.rgbReserved := LPixel.rgbRed;
        LPixel.rgbRed := GetRValue(AColor);
        LPixel.rgbGreen := GetGValue(AColor);
        LPixel.rgbBlue := GetBValue(AColor);

        Inc(LPixel);
      end;
    end;

    Result.AlphaFormat := afDefined;
  except
    Result.Free;
    raise;
  end;
end;

{ TMainForm }

procedure TMainForm.FormCreate(Sender: TObject);
begin
  FNoteIndex := -1;
  FNoteTexts := TStringList.Create;
  FNoteTexts.AddStrings(NOTE_TEXTS);

  ComboBoxStyle.Items.AddStrings(TStyleManager.StyleNames);
  ComboBoxStyle.ItemIndex := ComboBoxStyle.Items.IndexOf(TStyleManager.ActiveStyle.Name);

  CreateIcons;
  SelectNote(0);
end;

procedure TMainForm.FormDestroy(Sender: TObject);
begin
  FNoteTexts.Free;
end;

procedure TMainForm.CMStyleChanged(var AMessage: TMessage);
begin
  inherited;

  CreateIcons;
end;

function TMainForm.IconFontName: string;
begin
  if Screen.Fonts.IndexOf(ICON_FONT_WINDOWS_11) <> -1 then
    Exit(ICON_FONT_WINDOWS_11);

  Result := ICON_FONT_WINDOWS_10;
end;

procedure TMainForm.CreateIcons;
var
  LBitmap: TBitmap;
  LColor: TColor;
  LFontName: string;
  LIcon: TDemoIcon;
  LItem: TImageCollectionItem;
  LSize: Integer;
begin
  LColor := ColorToRGB(StyleServices.GetSystemColor(clBtnText));
  LFontName := IconFontName;

  ImageCollection.Images.Clear;

  for LIcon := Low(TDemoIcon) to High(TDemoIcon) do
  begin
    LItem := ImageCollection.Images.Add;
    LItem.Name := GetEnumName(TypeInfo(TDemoIcon), Ord(LIcon));

    for LSize in ICON_SIZES do
    begin
      LBitmap := CreateGlyphBitmap(LFontName, ICON_GLYPHS[LIcon], LSize, LColor);
      try
        LItem.SourceImages.Add.Image.Assign(LBitmap);
      finally
        LBitmap.Free;
      end;
    end;
  end;

  VirtualImageList.Add('', -1, -1);
end;

procedure TMainForm.SetStatus(const AText: string);
begin
  StatusBar.Panels[STATUS_PANEL_INDEX].Text := AText;
end;

{ ===== Notes list ===== }

procedure TMainForm.AddNote(const ATitle: string; const AText: string);
var
  LItem: TButtonBarCollectionItem;
begin
  ButtonBarNotes.Items.BeginUpdate;
  try
    LItem := ButtonBarNotes.Items.Add;
    LItem.Caption := ATitle;
    LItem.GroupIndex := NOTES_GROUP_INDEX;
    LItem.ImageIndex := Ord(diNoteEdited);
    LItem.Layout := blGlyphLeft;
    LItem.Tag := FNoteTexts.Add(AText);
    LItem.OnClick := NoteItemClick;
  finally
    ButtonBarNotes.Items.EndUpdate;
  end;

  SelectNote(LItem.Index);
  SetStatus(Format(StatusNoteCreated, [ATitle]));
end;

procedure TMainForm.SelectNote(const AIndex: Integer);
begin
  if FNoteIndex <> -1 then
  begin
    FNoteTexts[FNoteIndex] := MemoNote.Text;
    ButtonBarNotes.Item[FNoteIndex].Down := False;
  end;

  FNoteIndex := AIndex;

  ButtonBarNotes.Item[FNoteIndex].Down := True;

  MemoNote.Text := FNoteTexts[FNoteIndex];
  MemoNote.Modified := ButtonBarNotes.Item[FNoteIndex].ImageIndex = Ord(diNoteEdited);

  ActiveControl := MemoNote;
end;

procedure TMainForm.NoteItemClick(Sender: TObject);
begin
  SelectNote(TComponent(Sender).Tag);
end;

procedure TMainForm.MemoNoteChange(Sender: TObject);
begin
  if MemoNote.Modified then
    ButtonBarNotes.Item[FNoteIndex].ImageIndex := Ord(diNoteEdited);
end;

{ ===== Main bar ===== }

procedure TMainForm.ActionNewExecute(Sender: TObject);
begin
  AddNote(Format(NewNoteTitle, [ButtonBarNotes.Items.Count + 1]), '');
end;

procedure TMainForm.MenuItemTemplateClick(Sender: TObject);
var
  LMenuItem: TMenuItem;
begin
  LMenuItem := Sender as TMenuItem;

  AddNote(StripHotkey(LMenuItem.Caption), TEMPLATE_TEXTS[LMenuItem.Tag]);
end;

procedure TMainForm.ActionSaveExecute(Sender: TObject);
var
  LItem: TButtonBarCollectionItem;
begin
  LItem := ButtonBarNotes.Item[FNoteIndex];
  LItem.ImageIndex := Ord(diNote);

  MemoNote.Modified := False;

  SetStatus(Format(StatusNoteSaved, [LItem.Caption]));
end;

procedure TMainForm.ActionSaveUpdate(Sender: TObject);
begin
  ActionSave.Enabled := MemoNote.Modified;
end;

procedure TMainForm.ActionFontStyleExecute(Sender: TObject);
var
  LAction: TAction;
  LFontStyle: TFontStyle;
begin
  LAction := Sender as TAction;
  LFontStyle := TFontStyle(LAction.Tag);

  if LFontStyle in MemoNote.Font.Style then
    MemoNote.Font.Style := MemoNote.Font.Style - [LFontStyle]
  else
    MemoNote.Font.Style := MemoNote.Font.Style + [LFontStyle];

  LAction.Checked := LFontStyle in MemoNote.Font.Style;
end;

procedure TMainForm.ActionAlignExecute(Sender: TObject);
var
  LAction: TAction;
begin
  LAction := Sender as TAction;
  LAction.Checked := True;

  MemoNote.Alignment := TAlignment(LAction.Tag);
end;

procedure TMainForm.MenuItemSizeClick(Sender: TObject);
begin
  MemoNote.Font.Size := TMenuItem(Sender).Tag;
end;

procedure TMainForm.ItemInboxClick(Sender: TObject);
begin
  ButtonBarMain.ItemByName[ITEM_NAME_INBOX].Counter.Value := 0;

  SetStatus(StatusMailRead);
end;

procedure TMainForm.ItemInboxCounterChanged(Sender: TButtonBarCollectionItem; const ACounter: Integer;
  var AImageIndex: System.UITypes.TImageIndex);
begin
  if ACounter = 0 then
    AImageIndex := Ord(diMailRead)
  else
    AImageIndex := Ord(diMail);
end;

procedure TMainForm.CheckBoxOptionClick(Sender: TObject);
var
  LOptions: TButtonBarOptions;
begin
  LOptions := ButtonBarMain.Options - [opShowCaptions, opShowHints];

  if CheckBoxShowCaptions.Checked then
    Include(LOptions, opShowCaptions);

  if CheckBoxShowHints.Checked then
    Include(LOptions, opShowHints);

  ButtonBarMain.Options := LOptions;

  UpdateMainBarSize;
end;

procedure TMainForm.TrackBarButtonSizeChange(Sender: TObject);
begin
  UpdateMainBarSize;
end;

procedure TMainForm.UpdateMainBarSize;
var
  LButtonSize: Integer;
begin
  LButtonSize := TrackBarButtonSize.Position;

  if opShowCaptions in ButtonBarMain.Options then
    Inc(LButtonSize, CAPTION_HEIGHT);

  ButtonBarMain.Defaults.ButtonSize := LButtonSize;
  ButtonBarMain.Height := MulDiv(LButtonSize, CurrentPPI, Screen.DefaultPixelsPerInch);
end;

procedure TMainForm.CheckBoxGroupClick(Sender: TObject);
begin
  SetCategoryVisible(CATEGORY_CLIPBOARD, CheckBoxShowClipboard.Checked);
  SetCategoryVisible(CATEGORY_FORMAT, CheckBoxShowFormat.Checked);
  SetCategoryVisible(CATEGORY_ALIGNMENT, CheckBoxShowAlignment.Checked);
end;

procedure TMainForm.SetCategoryVisible(const ACategory: string; const AVisible: Boolean);
var
  LAction: TContainedAction;
begin
  for LAction in ActionList do
  if LAction.Category = ACategory then
    LAction.Visible := AVisible;
end;

procedure TMainForm.ButtonReceiveMailClick(Sender: TObject);
var
  LCounter: TButtonBarItemCounter;
begin
  LCounter := ButtonBarMain.ItemByName[ITEM_NAME_INBOX].Counter;
  LCounter.Value := LCounter.Value + 1;

  SetStatus(Format(StatusMailReceived, [LCounter.Value]));
end;

procedure TMainForm.ComboBoxStyleChange(Sender: TObject);
begin
  TStyleManager.SetStyle(ComboBoxStyle.Text);
end;

end.
