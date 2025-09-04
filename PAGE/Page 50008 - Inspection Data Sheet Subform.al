page 50408 "Inspection Data Sheet Subform"
{
    // version QC1.00

    //  Software Technologies
    // -----------------------------------------
    // Project : Quality Control Addon
    // QC1.00.00
    // No. Sign          Dev     Date            Description
    // --------------------------------------------------------------------------
    // 01  QC1.00.00     GB   07-20-09  New Page.

    AutoSplitKey = true;
    Caption = 'Lines';
    DeleteAllowed = true;
    InsertAllowed = true;
    PageType = ListPart;
    SourceTable = "Inspection Datasheet Line";
    ApplicationArea = All;
    UsageCategory = Administration;
    //UsageCategory = Documents;

    layout
    {
        area(content)
        {
            repeater(Control1000000000)
            {
                IndentationColumn = DescriptionIndent;
                IndentationControls = Description;
                field("Character Code"; "Character Code")
                {
                    // Editable = false;
                    ApplicationArea = All;
                }
                field("QC Test Method"; Rec."QC Test Method")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the QC Test Method field.';
                }
                field(Description; Description)
                {
                    // Editable = false;
                    ApplicationArea = All;
                }
                field("Sampling Plan Code"; "Sampling Plan Code")
                {
                    // Editable = false;
                    ApplicationArea = All;
                }
                field("Test Method"; rec."Test Method")
                {
                    ApplicationArea = all;
                }
                field("Unit of Measure Code"; "Unit of Measure Code")
                {
                    // Editable = false;
                    ApplicationArea = All;
                }
                field("Normal Value (Num)"; "Normal Value (Num)")
                {
                    // Editable = false;
                    ApplicationArea = All;
                }
                field("Min. Value (Num)"; "Min. Value (Num)")
                {
                    Editable = true;
                    ApplicationArea = All;

                    // trigger OnValidate()
                    // begin
                    //     CheckForOutOfSpec();
                    // end;

                }
                field("Max. Value (Num)"; "Max. Value (Num)")
                {
                    Editable = true;
                    ApplicationArea = All;

                    trigger OnValidate()
                    begin
                        CheckForOutOfSpec();
                        rec.Modify(true);
                    end;
                }
                field("Actual Value (Num)"; "Actual Value (Num)")
                {
                    BlankZero = true;
                    ApplicationArea = All;
                    trigger OnValidate()
                    begin
                        CheckForOutOfSpec();
                        rec.Modify(true);
                    end;
                }
                field("Actual  Value (Text)"; "Actual  Value (Text)")
                {
                    ApplicationArea = All;
                    trigger OnValidate()
                    begin
                        CheckForOutOfSpec();
                        rec.Modify(true);
                    end;
                }
                field("Our Spec"; Rec."Our Spec")
                {
                    ApplicationArea = All;
                    Editable = false;

                    // trigger OnValidate()
                    // begin
                    //     if rec."Our Spec" then
                    //         rec.Modify(true);
                    // end;

                }
                field("Normal Value (Text)"; "Normal Value (Text)")
                {
                    // Editable = false;
                    ApplicationArea = All;
                }
                // field("Min. Value (Text)"; "Min. Value (Text)")
                // {
                //     // Editable = false;
                //     ApplicationArea = All;
                // }
                // field("Max. Value (Text)"; "Max. Value (Text)")
                // {
                //     // Editable = false;
                //     ApplicationArea = All;
                // }

                // field(Accept; Accept)
                // {
                //     ApplicationArea = All;
                // }
                // field("Reason Code"; "Reason Code")
                // {
                //     ApplicationArea = All;
                // }
                field(Qualitative; Qualitative)
                {
                    Editable = false;
                    ApplicationArea = All;
                }
                // field("Inspection Persons"; "Inspection Persons")
                // {
                //     ApplicationArea = All;
                // }
                // field(Remarks; Remarks)
                // {
                //     ApplicationArea = All;
                // }
            }
        }
    }

    actions
    {
    }
    // trigger OnModifyRecord(): Boolean
    // begin
    //     CheckApproval();

    // end;

    trigger OnAfterGetRecord();
    begin
        DescriptionIndent := 0;
        CharacterCodeOnFormat;
        DescriptionOnFormat;
        CheckForOutOfSpec();
    end;

    var
        SpecTrue: Boolean;
        InspectDatasheetHeader: Record "Inspection Datasheet Header";
        InspectDatasheetLine: Record "Inspection Datasheet Line";
        char1: Char;
        [InDataSet]
        "Character CodeEmphasize": Boolean;
        [InDataSet]
        DescriptionEmphasize: Boolean;
        [InDataSet]
        DescriptionIndent: Integer;

    local procedure CharacterCodeOnFormat();
    begin
        "Character CodeEmphasize" := "Character Type" <> "Character Type"::Standard;
    end;

    local procedure DescriptionOnFormat();
    begin
        DescriptionEmphasize := "Character Type" <> "Character Type"::Standard;
        DescriptionIndent := Indentation;
    end;

    // procedure CheckApproval()
    // var
    //     IsCount: Integer;
    // begin
    //     IsCount := 0;
    //     // IsBoolean := false;
    //     InspectDatasheetHeader.Reset();
    //     InspectDatasheetHeader.SetRange("No.", Rec."Document No.");
    //     if rec.FindFirst() then begin
    //         InspectDatasheetLine.Reset();
    //         InspectDatasheetLine.SetRange("Document No.", InspectDatasheetHeader."No.");
    //         if InspectDatasheetLine.findfirst() then
    //             repeat
    //                 if InspectDatasheetLine."Our Spec" = true then begin
    //                     IsCount += 1;
    //                 end
    //             until rec.Next() = 0;
    //         if IsCount > 0 then begin
    //             InspectDatasheetHeader.Validate(Status, InspectDatasheetHeader.Status::"Pending for approval");
    //             InspectDatasheetHeader.Modify();
    //         end
    //         else
    //             InspectDatasheetHeader.Validate(Status, InspectDatasheetHeader.Status::"open");
    //         InspectDatasheetHeader.Modify();

    //     end;
    // end;




    //TMY / AYAN / 171024 / checking out of spec on validate of min max and actual value.
    // local procedure CheckForOutOfSpec()
    // begin
    //     IF (Rec."Min. Value (Num)" <> 0) AND (Rec."Actual Value (Num)" < Rec."Min. Value (Num)") then // act- 100 < min- 99
    //         Rec.Validate("Our Spec", true)
    //     Else If (Rec."Max. Value (Num)" <> 0) AND (Rec."Actual Value (Num)" > Rec."Max. Value (Num)") then // act- 100 > Max-99
    //         Rec.Validate("Our Spec", true)
    //     Else
    //         Rec.Validate("Our Spec", false);
    //     rec.Modify(true);
    // end;
}

