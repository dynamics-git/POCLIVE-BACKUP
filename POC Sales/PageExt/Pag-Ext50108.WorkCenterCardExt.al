pageextension 50108 "Work Center Card Ext" extends "Work Center Card"
{
    layout
    {
        addafter("Last Date Modified")
        {
            field("Cost Driver"; Rec."Cost Driver")
            {
                ApplicationArea = All;
                ToolTip = 'Specifies the value of the Unit Cost Calculation field.';
                trigger OnValidate()
                begin
                    if Rec."Cost Driver" = Rec."Cost Driver"::Time then begin
                        IsEditableMach := true;
                        IsEditableLab := true;
                        IsEditableProd := true;
                        IsEditableMethod := true;
                    end else begin
                        IsEditableMach := false;
                        IsEditableLab := false;
                        IsEditableProd := false;
                        IsEditableMethod := false;
                    end;
                end;
            }
            field("Cost Method"; Rec."Cost Method")
            {
                ApplicationArea = All;
                ToolTip = 'Specifies the value of the Cost Method field.';
                Editable = IsEditableMethod;
                trigger OnValidate()
                begin
                    if Rec."Cost Method" = Rec."Cost Method"::Labour then begin
                        IsEditableMach := false;
                        IsEditableLab := true;
                        IsEditableProd := true;
                    end else begin
                        IsEditableMach := true;
                        IsEditableLab := false;
                        IsEditableProd := true
                    end;


                end;
            }

            field("No. of Machine"; Rec."No. of Machine")
            {
                ApplicationArea = all;
                Editable = IsEditableMach;
            }
            field("No. of Labour"; Rec."No. of Labour")
            {
                ApplicationArea = all;
                Editable = IsEditableLab;
            }
            field("Production Quantity"; Rec."Production Quantity")
            {
                ApplicationArea = all;
                Editable = IsEditableProd;
            }
        }
    }
    trigger OnAfterGetRecord()
    begin
        if Rec."Cost Driver" = Rec."Cost Driver"::Time then begin
            IsEditableMach := true;
            IsEditableLab := true;
            IsEditableProd := true;
            IsEditableMethod := true;
        end else begin
            IsEditableMach := false;
            IsEditableLab := false;
            IsEditableProd := false;
            IsEditableMethod := false;
        end;
    end;

    var
        IsEditableMach: Boolean;
        IsEditableLab: Boolean;
        IsEditableProd: Boolean;
        IsEditableMethod: Boolean;
}
