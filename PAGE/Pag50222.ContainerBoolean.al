page 50222 "Container Boolean"
{
    Caption = 'Container Boolean (True = Hide)';
    PageType = List;
    SourceTable = "Container Boolean";
    AutoSplitKey = true;
    DelayedInsert = true;

    layout
    {
        area(Content)
        {
            repeater(General)
            {
                field("line No."; Rec."line No.")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the line No. field.', Comment = '%';
                    Visible = false;
                }
                field(FRT; Rec.FRT)
                {
                    ApplicationArea = All;
                    Caption = 'FRT';
                    ToolTip = 'Specifies the FRT option';
                }
                field(THC; Rec.THC)
                {
                    ApplicationArea = All;
                    Caption = 'THC';
                    ToolTip = 'Specifies the THC option';
                }
                field(DOX; Rec.DOX)
                {
                    ApplicationArea = All;
                    Caption = 'DOX';
                    ToolTip = 'Specifies the DOX option';
                }
                field(SEAL; Rec.SEAL)
                {
                    ApplicationArea = All;
                    Caption = 'SEAL';
                    ToolTip = 'Specifies the SEAL option';
                }
                field(TELEX; Rec.TELEX)
                {
                    ApplicationArea = All;
                    Caption = 'TELEX';
                    ToolTip = 'Specifies the TELEX option';
                }
                field(FWDG; Rec.FWDG)
                {
                    ApplicationArea = All;
                    Caption = 'FWDG';
                    ToolTip = 'Specifies the FWDG option';
                }
                field(SURVEYOR; Rec.SURVEYOR)
                {
                    ApplicationArea = All;
                    Caption = 'SURVEYOR';
                    ToolTip = 'Specifies the SURVEYOR option';
                }
                field(TRUCK; Rec.TRUCK)
                {
                    ApplicationArea = All;
                    Caption = 'TRUCK';
                    ToolTip = 'Specifies the TRUCK option';
                }
                field("Part of"; rec."Part of")
                {
                    ApplicationArea = all;
                    Visible = false;
                }
                field("INSURANCE PREMIUM"; Rec."INSURANCE PREMIUM")
                {
                    ApplicationArea = All;
                    Caption = 'Insurance Premium';
                    ToolTip = 'Specifies if Insurance Premium applies';
                }
                field(DGC; Rec.DGC)
                {
                    ApplicationArea = All;
                    Caption = 'DGC';
                    ToolTip = 'Specifies if DGC charges apply';
                }
                field("DIVERSION CHARGES"; Rec."DIVERSION CHARGES")
                {
                    ApplicationArea = All;
                    Caption = 'Diversion Charges';
                    ToolTip = 'Specifies if Diversion Charges apply';
                }
                field("STUFFING CHARGES"; Rec."STUFFING CHARGES")
                {
                    ApplicationArea = All;
                    Caption = 'Stuffing Charges';
                    ToolTip = 'Specifies if Stuffing Charges apply';
                }
                field("OTHER CHARGES"; Rec."OTHER CHARGES")
                {
                    ApplicationArea = All;
                    Caption = 'Other Charges';
                    ToolTip = 'Specifies if Other Charges apply';
                }
                field("Weighbridge Charges"; "Weighbridge Charges")
                {
                    ApplicationArea = all;
                }
                field("VGM Charges"; "VGM Charges")
                {
                    ApplicationArea = all;
                }

            }

        }


    }

    actions
    {
        area(Processing)
        {
            action("Set All True")
            {
                ApplicationArea = All;
                Image = Approve;
                ToolTip = 'Set all boolean fields to true';

                trigger OnAction()
                begin
                    Rec.FRT := true;
                    Rec.THC := true;
                    Rec.DOX := true;
                    Rec.SEAL := true;
                    Rec.TELEX := true;
                    Rec.FWDG := true;
                    Rec.SURVEYOR := true;
                    Rec.TRUCK := true;
                    rec."INSURANCE PREMIUM" := true;
                    rec.DGC := true;
                    rec."DIVERSION CHARGES" := true;
                    rec."STUFFING CHARGES" := true;
                    rec."OTHER CHARGES" := true;
                    Rec.Modify();
                    CurrPage.Update();
                end;
            }
            action("Undo")
            {
                ApplicationArea = All;
                Image = Reject;
                ToolTip = 'Set all boolean fields to false';

                trigger OnAction()
                begin
                    Rec.FRT := false;
                    Rec.THC := false;
                    Rec.DOX := false;
                    Rec.SEAL := false;
                    Rec.TELEX := false;
                    Rec.FWDG := false;
                    Rec.SURVEYOR := false;
                    Rec.TRUCK := false;
                    rec."INSURANCE PREMIUM" := false;
                    rec.DGC := false;
                    rec."DIVERSION CHARGES" := false;
                    rec."STUFFING CHARGES" := false;
                    rec."OTHER CHARGES" := false;
                    Rec.Modify();
                    CurrPage.Update();
                end;
            }
        }

    }
    trigger OnOpenPage()
    begin
        Rec.FRT := true;
        Rec.THC := true;
        Rec.DOX := true;
        Rec.SEAL := true;
        Rec.TELEX := true;
        Rec.FWDG := true;
        Rec.SURVEYOR := true;
        Rec.TRUCK := true;
        rec."INSURANCE PREMIUM" := true;
        rec.DGC := true;
        rec."DIVERSION CHARGES" := true;
        rec."STUFFING CHARGES" := true;
        rec."OTHER CHARGES" := true;
    end;
    // trigger OnNewRecord(BelowxRec: Boolean)
    // begin
    //     NewLine();
    // end;
}
