unit Form.Main;

interface

uses
  Winapi.Messages, Winapi.Windows, System.Actions, System.Classes, System.ImageList, System.SysUtils, System.Variants,
  Vcl.ActnList, Vcl.ComCtrls, Vcl.Controls, Vcl.Dialogs, Vcl.Forms, Vcl.Graphics, Vcl.ImgList, Vcl.Menus,
  ButtonBar.Control, Vcl.ExtCtrls;

type
  TMainForm = class(TForm)
    ActionDemo2: TAction;
    ActionDemo2Popup: TAction;
    ActionDemo4Popup: TAction;
    ActionList: TActionList;
    ButtonBar4: TButtonBar;
    ImageList: TImageList;
    MenuItemPopupMenuDemo2: TMenuItem;
    MenuItemPopupMenuDemo4: TMenuItem;
    PopupMenuDemo2: TPopupMenu;
    PopupMenuDemo4: TPopupMenu;
    ActionTest5: TAction;
    PageControl1: TPageControl;
    TabSheet1: TTabSheet;
    ButtonBar1: TButtonBar;
    Panel1: TPanel;
    ButtonBar2: TButtonBar;
    PageScroller1: TPageScroller;
    Panel2: TPanel;
    ButtonBar3: TButtonBar;
    procedure ActionDemo2Execute(Sender: TObject);
    procedure ActionDemo2PopupExecute(Sender: TObject);
    procedure ActionDemo4PopupExecute(Sender: TObject);
    procedure ActionTest5Execute(Sender: TObject);
  end;

var
  MainForm: TMainForm;

implementation

{$R *.dfm}

procedure TMainForm.ActionDemo2Execute(Sender: TObject);
begin
  ShowMessage('Demo 2 button click');
end;

procedure TMainForm.ActionDemo2PopupExecute(Sender: TObject);
begin
  ShowMessage('Demo 2 popup click');
end;

procedure TMainForm.ActionDemo4PopupExecute(Sender: TObject);
begin
  ShowMessage('Demo 4 only popup click');
end;

procedure TMainForm.ActionTest5Execute(Sender: TObject);
begin
  ActionTest5.Visible := False;
end;

end.
