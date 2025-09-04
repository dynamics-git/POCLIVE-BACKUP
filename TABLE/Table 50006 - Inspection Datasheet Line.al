table 50406 "Inspection Datasheet Line"
{
    // version QC1.00

    //  Software Technologies
    // -----------------------------------------
    // Project : Quality Control Addon
    // QC1.00.00
    // No. Sign          Dev     Date            Description
    // --------------------------------------------------------------------------
    // 01  QC1.00.00     GB   07-20-09  New Table

    Caption = 'Inspection Datasheet Line';
    DataClassification = CustomerContent;

    fields
    {
        field(1; "Document No."; Code[20])
        {
            Caption = 'Document No.';
            NotBlank = true;
            TableRelation = "Inspection Datasheet Header"."No.";
        }
        field(2; "Line No."; Integer)
        {
            Caption = 'Line No.';
        }
        field(3; "Character Code"; Code[20])
        {
            Caption = 'Character Code';
            TableRelation = Characteristic.Code;
        }
        field(4; Description; Text[50])
        {
            Caption = 'Description';
        }
        field(5; "Sampling Plan Code"; Code[20])
        {
            Caption = 'Sampling Plan Code';
            TableRelation = "Sampling Plan Header".Code;
        }
        field(6; "Normal Value (Num)"; Decimal)
        {
            BlankZero = true;
            Caption = 'Normal Value (Num)';
            DecimalPlaces = 0 : 5;
        }
        field(7; "Min. Value (Num)"; Decimal)
        {
            BlankZero = true;
            Caption = 'Min. Value (Num)';
            DecimalPlaces = 0 : 5;
            // trigger OnValidate()
            // begin
            //     CheckForOutOfSpec();
            // end;
        }
        field(8; "Max. Value (Num)"; Decimal)
        {
            BlankZero = true;
            Caption = 'Max. Value (Num)';
            DecimalPlaces = 0 : 5;
            // trigger OnValidate()
            // begin
            //     CheckForOutOfSpec();
            // end;
        }

        field(9; "Actual Value (Num)"; Decimal)
        {
            BlankZero = true;
            Caption = 'Actual Value (Num)';
            DecimalPlaces = 0 : 5;
            trigger OnValidate();
            begin
                // rec.Modify();
                // CheckForOutOfSpec();
                // rec.Modify(true);
            end;


        }
        field(10; "Normal Value (Text)"; Code[20])
        {
            Caption = 'Normal Value (Text)';
        }
        field(11; "Min. Value (Text)"; Code[20])
        {
            Caption = 'Min. Value (Text)';
        }
        field(12; "Max. Value (Text)"; Code[20])
        {
            Caption = 'Max. Value (Text)';
        }
        field(13; "Actual  Value (Text)"; Code[20])
        {
            Caption = 'Actual  Value (Text)';

            trigger OnValidate();
            begin
                if "Actual  Value (Text)" <> '' then begin
                    TESTFIELD("Character Type", "Character Type"::Standard);
                    TESTFIELD(Qualitative, true);
                end;
            end;
        }
        field(14; "Unit of Measure Code"; Code[20])
        {
            Caption = 'Unit of Measure Code';
            TableRelation = "Unit of Measure";
        }
        field(15; "Character Group No."; Integer)
        {
            Caption = 'Character Group No.';
        }
        field(16; Accept; Boolean)
        {
            Caption = 'Accept';

            trigger OnValidate();
            begin
                if Accept then
                    TESTFIELD("Character Type", "Character Type"::Standard);
            end;
        }
        field(17; "Lot Size - Min"; Decimal)
        {
            BlankZero = true;
            Caption = 'Lot Size - Min';
            DecimalPlaces = 0 : 0;
            MinValue = 0;
        }
        field(18; "Lot Size - Max"; Decimal)
        {
            BlankZero = true;
            Caption = 'Lot Size - Max';
            DecimalPlaces = 0 : 0;
            MinValue = 0;
        }
        field(19; "Sampling Size"; Decimal)
        {
            BlankZero = true;
            Caption = 'Sampling Size';
            DecimalPlaces = 0 : 0;
            MinValue = 0;
        }
        field(20; "Allowable Defects - Min"; Decimal)
        {
            BlankZero = true;
            Caption = 'Allowable Defects - Min';
            DecimalPlaces = 0 : 0;
            MinValue = 0;
        }
        field(21; "Allowable Defects - Max"; Decimal)
        {
            BlankZero = true;
            Caption = 'Allowable Defects - Max';
            DecimalPlaces = 0 : 0;
            MinValue = 0;
        }
        field(29; "Reason Code"; Code[20])
        {
            Caption = 'Reason Code';
            TableRelation = "Quality Reason Code";
        }
        field(30; Remarks; Text[50])
        {
            Caption = 'Remarks';
        }
        field(31; "Inspection Persons"; Text[100])
        {
            Caption = 'Inspection Persons';
        }
        field(35; "Character Type"; Option)
        {
            Caption = 'Character Type';
            OptionCaption = 'Standard,Heading,Begin,End';
            OptionMembers = Standard,Heading,"Begin","End";
        }
        field(36; Indentation; Integer)
        {
            Caption = 'Indentation';
        }
        field(37; Qualitative; Boolean)
        {
            Caption = 'Qualitative';
        }
        field(40; "Mandatory Test"; Boolean)
        {
        }
        //ija(11/7/23)
        field(41; "Lot No"; Integer)
        {
            Caption = 'Lot No';
        }
        field(42; "Lot Date"; Date)
        {
            Caption = 'Lot Date';
        }
        field(43; "Qty Description"; Text[100])
        {
            Caption = 'Qty Description';
        }
        field(44; "QC Test Method"; Code[20])
        {
            DataClassification = ToBeClassified;
            TableRelation = "QC Test Method";
        }
        field(45; "Our Spec"; Boolean)
        {
            Caption = 'Out of Spec';
            DataClassification = ToBeClassified;
            Editable = true;

        }
        field(46; "Test Method"; code[20])
        {
            DataClassification = ToBeClassified;
        }
        field(47; "Batch No."; Text[50])
        {
            DataClassification = ToBeClassified;
        }
        field(48; "Quantity"; Decimal)
        {
            DataClassification = ToBeClassified;
        }
        field(50073; "Batch UOM"; code[10])
        {
            DataClassification = ToBeClassified;
        }

        //TMY / AYAN / 201224 / adding new fields for hours - By Vijay TTD
        field(50074; "1"; Text[50])
        {
            DataClassification = ToBeClassified;
        }
        field(50075; "2"; Text[50])
        {
            DataClassification = ToBeClassified;
        }
        field(50076; "3"; Text[50])
        {
            DataClassification = ToBeClassified;
        }
        field(50077; "4"; Text[50])
        {
            DataClassification = ToBeClassified;
        }
        field(50078; "5"; Text[50])
        {
            DataClassification = ToBeClassified;
        }
        field(50079; "6"; Text[50])
        {
            DataClassification = ToBeClassified;
        }
        field(50080; "7"; Text[50])
        {
            DataClassification = ToBeClassified;
        }
        field(50081; "8"; Text[50])
        {
            DataClassification = ToBeClassified;
        }
        field(50082; "9"; Text[50])
        {
            DataClassification = ToBeClassified;
        }
        field(50083; "10"; Text[50])
        {
            DataClassification = ToBeClassified;
        }
        field(50084; "11"; Text[50])
        {
            DataClassification = ToBeClassified;
        }
        field(50085; "12"; Text[50])
        {
            DataClassification = ToBeClassified;
        }
        field(50086; "13"; Text[50])
        {
            DataClassification = ToBeClassified;
        }
        field(50087; "14"; Text[50])
        {
            DataClassification = ToBeClassified;
        }
        field(50088; "15"; Text[50])
        {
            DataClassification = ToBeClassified;
        }
        field(50089; "16"; Text[50])
        {
            DataClassification = ToBeClassified;
        }
        field(50090; "17"; Text[50])
        {
            DataClassification = ToBeClassified;
        }
        field(50091; "18"; Text[50])
        {
            DataClassification = ToBeClassified;
        }
        field(50092; "19"; Text[50])
        {
            DataClassification = ToBeClassified;
        }
        field(50093; "20"; Text[50])
        {
            DataClassification = ToBeClassified;
        }
        field(50094; "21"; Text[50])
        {
            DataClassification = ToBeClassified;
        }
        field(50095; "22"; Text[50])
        {
            DataClassification = ToBeClassified;
        }
        field(50096; "23"; Text[50])
        {
            DataClassification = ToBeClassified;
        }
        field(50097; "24"; Text[50])
        {
            DataClassification = ToBeClassified;
        }
    }

    keys
    {
        key(Key1; "Document No.", "Line No.")
        {
        }
        key(Key2; "Character Code", "Character Group No.")
        {
        }
        key(Key3; "Document No.", "Character Code", "Character Group No.", Accept)
        {
            SumIndexFields = "Min. Value (Num)";
        }
        key(Key4; "Character Group No.")
        {
        }
    }



    fieldgroups
    {
    }

    // trigger OnModify();
    // begin
    //     // CheckApproval;
    //     // TestStatusOpen; 
    //     // InspectDatasheetHeader.MODIFY(true); // not allowing saving the data of our spec boolean .
    // end;

    trigger OnInsert()
    begin
        // CheckApproval;
        // CheckOnSpec();

    end;

    // trigger OnInsert()
    // begin

    // end;

    var
        IsBoolean: Boolean;
        InspectDatasheetLine: record "Inspection Datasheet Line";
        InspectDatasheetHeader: Record "Inspection Datasheet Header";
        Text000: Label '%1 should be standard.';
        Text001: Label 'Qualitative should be yes.';

    procedure TestStatusOpen();
    begin
        InspectDatasheetHeader.SETRANGE("No.", "Document No.");
        InspectDatasheetHeader.FIND('-');
        if InspectDatasheetHeader.Status = InspectDatasheetHeader.Status::Released then
            InspectDatasheetHeader.TESTFIELD(Status, InspectDatasheetHeader.Status::Open);
    end;

    //TMY / AYAN / 171024 / checking out of spec on validate of min max and actual value.
    procedure CheckForOutOfSpec()
    begin
        IF (Rec."Min. Value (Num)" <> 0) AND (Rec."Actual Value (Num)" < Rec."Min. Value (Num)") then // act- 100 < min- 99
            Rec.Validate("Our Spec", true)
        Else If (Rec."Max. Value (Num)" <> 0) AND (Rec."Actual Value (Num)" > Rec."Max. Value (Num)") then // act- 100 > Max-99
            Rec.Validate("Our Spec", true)
        Else
            Rec.Validate("Our Spec", false);
        rec.Modify(true);
    end;
}

