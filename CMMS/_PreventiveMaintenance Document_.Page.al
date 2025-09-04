page 50214 "PreventiveMaintenance Document"
{
    Caption = 'Preventive Maintenance';
    PageType = Document;
    SourceTable = "Preventive Maintenance Header";

    layout
    {
        area(content)
        {
            group(General)
            {
                field("PM No."; Rec."PM No.")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the PM No. field.';

                    trigger OnAssistEdit()
                    begin
                        rec.AssistEdit(xRec);
                        CurrPage.Update();
                    end;
                }
                field("PM Desc"; Rec."PM Desc")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the PM Description field.';
                }
                field("Equipment No."; Rec."Equipment No.")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Equipment No. field.';
                }
                field("Equipment Desc"; Rec."Equipment Desc")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Equipment Description field.';
                }
                field("Route No."; Rec."Route No.")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Route No. field.';
                }
                field("Route Desc"; Rec."Route Desc")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Route Desc field.';
                }
                field("Next Job Plan"; Rec."Next Job Plan")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Next Job Plan field.';
                }
                field("Next Due Date"; Rec."Next Due Date")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Next Due Date field.';
                }
            }
            group(Details)
            {
                Caption = 'Work Order Details';

                field("Work Order Status"; Rec."Work Order Status")
                {
                    ApplicationArea = All;
                }
                field("Work Order Type"; Rec."Work Order Type")
                {
                    ApplicationArea = All;
                }
                field("PM Posting Group"; Rec."PM Posting Group")
                {
                    ApplicationArea = All;
                }
                field(Supervisor; Rec.Supervisor)
                {
                    ApplicationArea = All;
                }
                field(Craft; Rec.Craft)
                {
                    ApplicationArea = All;
                }
                field("No. Of Work Orders Generated"; Rec."No. Of Work Orders Generated")
                {
                    ApplicationArea = All;
                    Editable = false;
                }
            }
            part("Preventive Maintenance Lines"; "PM Job Plans")
            {
                SubPageLink = "PM No."=field("PM No.");
                ApplicationArea = All;
            }
            group("Time Based Maintenance")
            {
                field("Frequency In Hours"; Rec."Frequency In Hours")
                {
                    Editable = (Rec.Frequency = '');
                    ApplicationArea = All;

                    trigger OnValidate()
                    begin
                        if Format(Rec."Frequency In Hours") <> '' then begin
                            // Message(Format(Rec."Frequency In Hours"));
                            FrequencyEditable:=false;
                        end
                        else
                        begin
                            FrequencyEditable:=true;
                        end;
                    end;
                }
                field(Frequency; Rec.Frequency)
                {
                    Editable = FrequencyEditable;
                    ApplicationArea = All;
                }
                field("First Start Date"; Rec."First Start Date")
                {
                    ApplicationArea = All;
                }
                field("Last WO Target Start Date"; Rec."Last WO Target Start Date")
                {
                    ApplicationArea = All;
                }
                field("Last WO Completion Date"; Rec."Last WO Completion Date")
                {
                    ApplicationArea = All;
                }
                field("Use Target Start Date"; Rec."Use Target Start Date")
                {
                    ApplicationArea = All;
                }
                field("Override Next Due Date"; Rec."Override Next Due Date")
                {
                    ApplicationArea = All;
                }
            }
        }
    }
    var FrequencyEditable: Boolean;
    trigger OnAfterGetRecord()
    begin
        FrequencyEditable:=true;
    end;
}
