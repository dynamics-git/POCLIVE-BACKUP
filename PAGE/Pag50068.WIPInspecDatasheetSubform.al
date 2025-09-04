page 50068 "WIP Inspec. Datasheet Subform"
{
    ApplicationArea = All;
    Caption = 'WIP Inspec. Datasheet Subform';
    PageType = ListPart;
    SourceTable = "Inspection Datasheet Line";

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
                    Visible = false;
                }
                field("Min. Value (Num)"; "Min. Value (Num)")
                {
                    Editable = true;
                    ApplicationArea = All;

                    trigger OnValidate()
                    begin
                        if (InspectDatasheetHeader."Source Type" <> InspectDatasheetHeader."Source Type"::WIP) then
                            CheckForOutOfSpec();
                    end;

                }
                field("Max. Value (Num)"; "Max. Value (Num)")
                {
                    Editable = true;
                    ApplicationArea = All;

                    trigger OnValidate()
                    begin
                        if (InspectDatasheetHeader."Source Type" <> InspectDatasheetHeader."Source Type"::WIP) then
                            CheckForOutOfSpec();
                    end;
                }
                field("Actual Value (Num)"; "Actual Value (Num)")
                {
                    BlankZero = true;
                    ApplicationArea = All;
                    Visible = false;
                    trigger OnValidate()
                    begin
                        if (InspectDatasheetHeader."Source Type" <> InspectDatasheetHeader."Source Type"::WIP) then
                            CheckForOutOfSpec();
                    end;
                }
                field("Actual  Value (Text)"; "Actual  Value (Text)")
                {
                    ApplicationArea = All;
                    Visible = false;
                }
                field("Our Spec"; Rec."Our Spec")
                {
                    ApplicationArea = All;
                    Visible = false;

                    // trigger OnValidate()
                    // begin
                    //     if (rec."Our Spec") AND (InspectDatasheetHeader."Source Type" <> InspectDatasheetHeader."Source Type"::WIP) then
                    //         rec.CheckOnSpec();      // TMY // ADARSH // 12-04-24


                    // end;

                }
                field("Normal Value (Text)"; "Normal Value (Text)")
                {
                    // Editable = false;
                    ApplicationArea = All;
                    Visible = false;
                }

                field(Qualitative; Qualitative)
                {
                    Editable = false;
                    ApplicationArea = All;
                    Visible = false;
                }


                //TMY / AYAN / 201224 / added new fieds for hours entry
                field("1"; Rec."1")
                {
                    ToolTip = 'Specifies the value of the 1 field.', Comment = '%';
                }
                field("2"; Rec."2")
                {
                    ToolTip = 'Specifies the value of the 2 field.', Comment = '%';
                }
                field("3"; Rec."3")
                {
                    ToolTip = 'Specifies the value of the 3 field.', Comment = '%';
                }
                field("4"; Rec."4")
                {
                    ToolTip = 'Specifies the value of the 4 field.', Comment = '%';
                }
                field("5"; Rec."5")
                {
                    ToolTip = 'Specifies the value of the 5 field.', Comment = '%';
                }
                field("6"; Rec."6")
                {
                    ToolTip = 'Specifies the value of the 6 field.', Comment = '%';
                }
                field("7"; Rec."7")
                {
                    ToolTip = 'Specifies the value of the 7 field.', Comment = '%';
                }
                field("8"; Rec."8")
                {
                    ToolTip = 'Specifies the value of the 8 field.', Comment = '%';
                }
                field("9"; Rec."9")
                {
                    ToolTip = 'Specifies the value of the 9 field.', Comment = '%';
                }
                field("10"; Rec."10")
                {
                    ToolTip = 'Specifies the value of the 10 field.', Comment = '%';
                }
                field("11"; Rec."11")
                {
                    ToolTip = 'Specifies the value of the 11 field.', Comment = '%';
                }
                field("12"; Rec."12")
                {
                    ToolTip = 'Specifies the value of the 12 field.', Comment = '%';
                }
                field("13"; Rec."13")
                {
                    ToolTip = 'Specifies the value of the 13 field.', Comment = '%';
                }
                field("14"; Rec."14")
                {
                    ToolTip = 'Specifies the value of the 14 field.', Comment = '%';
                }
                field("15"; Rec."15")
                {
                    ToolTip = 'Specifies the value of the 15 field.', Comment = '%';
                }
                field("16"; Rec."16")
                {
                    ToolTip = 'Specifies the value of the 16 field.', Comment = '%';
                }
                field("17"; Rec."17")
                {
                    ToolTip = 'Specifies the value of the 17 field.', Comment = '%';
                }
                field("18"; Rec."18")
                {
                    ToolTip = 'Specifies the value of the 18 field.', Comment = '%';
                }
                field("19"; Rec."19")
                {
                    ToolTip = 'Specifies the value of the 19 field.', Comment = '%';
                }
                field("20"; Rec."20")
                {
                    ToolTip = 'Specifies the value of the 20 field.', Comment = '%';
                }
                field("21"; Rec."21")
                {
                    ToolTip = 'Specifies the value of the 21 field.', Comment = '%';
                }
                field("22"; Rec."22")
                {
                    ToolTip = 'Specifies the value of the 22 field.', Comment = '%';
                }
                field("23"; Rec."23")
                {
                    ToolTip = 'Specifies the value of the 23 field.', Comment = '%';
                }
                field("24"; Rec."24")
                {
                    ToolTip = 'Specifies the value of the 24 field.', Comment = '%';
                }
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
        InspectDatasheetHeader.Reset();
        InspectDatasheetHeader.SetRange("No.", Rec."Document No.");

        DescriptionIndent := 0;
        CharacterCodeOnFormat;
        DescriptionOnFormat;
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
    local procedure CheckForOutOfSpec()
    begin
        IF (Rec."Min. Value (Num)" <> 0) AND (Rec."Actual Value (Num)" < Rec."Min. Value (Num)") then // act- 100 < min- 99
            rec."Our Spec" := true
        Else If (Rec."Max. Value (Num)" <> 0) AND (Rec."Actual Value (Num)" > Rec."Max. Value (Num)") then // act- 100 > Max-99
            // Rec.Validate("Our Spec", true);
        rec."Our Spec" := true
        Else
        // Rec.Validate("Our Spec", false);
        rec."Our Spec" := true;
    end;
}
