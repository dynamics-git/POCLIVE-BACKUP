tableextension 50008 "Family Line Ext" extends "Family Line"
{

    fields
    {
        modify("Item No.")
        {
            trigger OnAfterValidate()
            var
                CostSheet: Record "Monthly Cost Sheet Line";
                FamHdr: Record Family;
            begin
                FamHdr.Get(Rec."Family No.");
                CostSheet.Reset();
                CostSheet.SetRange("Document No.", FamHdr."Structure Code");
                CostSheet.SetRange(Month, Date2DMY(WorkDate(), 2));
                CostSheet.SetRange(year, Date2DMY(WorkDate(), 3));
                CostSheet.SetRange("Item No.", Rec."Item No.");
                if not CostSheet.FindFirst() then;
                // Message('Item No : %1 is not a part of this Structure : %2', Rec."Item No.", FamHdr."Structure Code");
            end;
        }
        // Add changes to table fields here
        field(50000; "Rounting Code"; Code[20])
        {
            Caption = 'Routing Code';
            DataClassification = ToBeClassified;
            TableRelation = "Routing Header";
        }
        field(50001; "Yield %"; Decimal)
        {
            Caption = 'Yield %';
            DataClassification = ToBeClassified;
        }
        field(50002; "Prod. BOM No"; Code[20])
        {
            DataClassification = ToBeClassified;
            Caption = 'Prod. BOM No';
            TableRelation = "Production BOM Header";
            ObsoleteState = Pending;
            ObsoleteReason = 'Not Require';
        }
    }

    var
        myInt: Integer;
}