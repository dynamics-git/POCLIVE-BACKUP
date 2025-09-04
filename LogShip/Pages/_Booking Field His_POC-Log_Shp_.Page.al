page 50256 "Booking Field His_POC-Log_Shp"
{
    ApplicationArea = All;
    Caption = 'Booking Field History';
    PageType = List;
    SourceTable = "Booking Field His_POC-Log_Shp";
    UsageCategory = Administration;
    Editable = false;

    layout
    {
        area(content)
        {
            repeater(General)
            {
                field("Entry No."; Rec."Entry No.")
                {
                    ToolTip = 'Specifies the value of the Entry No. field.';
                    ApplicationArea = All;
                }
                field("Booking No."; Rec."Booking No.")
                {
                    ToolTip = 'Specifies the value of the Booking No. field.';
                    ApplicationArea = All;
                }
                field("Vessel No."; Rec."Vessel No.")
                {
                    ToolTip = 'Specifies the value of the Vessel No. field.';
                    ApplicationArea = All;
                }
                field("Updated Date & Time"; Rec."Updated Date & Time")
                {
                    ToolTip = 'Specifies the value of the Updated Date & Time field.';
                    ApplicationArea = All;
                }
                field("Updated by (User ID)"; Rec."Updated by (User ID)")
                {
                    ToolTip = 'Specifies the value of the Updated by (User ID) field.';
                    ApplicationArea = All;
                }
                field("Type"; Rec."Type")
                {
                    ToolTip = 'Specifies the value of the Type field.';
                    ApplicationArea = All;
                }
                field(SystemCreatedAt; Rec.SystemCreatedAt)
                {
                    ToolTip = 'Specifies the value of the SystemCreatedAt field.';
                    ApplicationArea = All;
                }
                field(SystemCreatedBy; Rec.SystemCreatedBy)
                {
                    ToolTip = 'Specifies the value of the SystemCreatedBy field.';
                    ApplicationArea = All;
                }
                field(SystemId; Rec.SystemId)
                {
                    ToolTip = 'Specifies the value of the SystemId field.';
                    ApplicationArea = All;
                }
                field(SystemModifiedAt; Rec.SystemModifiedAt)
                {
                    ToolTip = 'Specifies the value of the SystemModifiedAt field.';
                    ApplicationArea = All;
                }
                field(SystemModifiedBy; Rec.SystemModifiedBy)
                {
                    ToolTip = 'Specifies the value of the SystemModifiedBy field.';
                    ApplicationArea = All;
                }
            }
        }
    }
}
