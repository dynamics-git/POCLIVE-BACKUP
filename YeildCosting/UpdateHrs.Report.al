report 50007 "Update Total Hours"
{
    UsageCategory = ReportsAndAnalysis;
    ApplicationArea = All;
    ProcessingOnly = true;
    dataset
    {
        dataitem("Item Journal Line"; "Item Journal Line")
        {
            // trigger OnAfterGetRecord()
            // var
            //     ItemJnlLine: Record "Item Journal Line";
            // begin
            //     ItemJnlLine.Reset();
            //     ItemJnlLine.SetRange("Journal Template Name", "Journal Template Name");
            //     ItemJnlLine.SetRange("Journal Batch Name", "Journal Batch Name");
            //     ItemJnlLine.SetRange("Document No.", "Document No.");
            //     ItemJnlLine.SetFilter("Total Hours", '>%1', 0);
            //     if WorkCenterNo <> '' then
            //         ItemJnlLine.SetRange("No.", WorkCenterNo);
            //     //ItemJnlLine.SetRange("Entry Type", ItemJnlLine."Entry Type"::Output);
            //     // ItemJnlLine.SetAutoCalcFields("Cost Driver");
            //     //ItemJnlLine.SetRange("Cost Driver", "Cost Driver"::Time);
            //     if ItemJnlLine.FindSet() then
            //         repeat
            //             ItemJnlLine.Validate("Total Hours", TotalHrs);
            //             ItemJnlLine.Modify();
            //         until ItemJnlLine.Next() = 0;
            //     /*  "Item Journal Line"."Total Hours" := TotalHrs;
            //      "Item Journal Line".Amount := Round(("Item Journal Line"."Total Hours" * "Item Journal Line"."Std. Unit Cost" * "Item Journal Line"."Calc Perc"), 0.01);
            //      "Item Journal Line".Validate(Amount);
            //      "Item Journal Line"."Unit Cost" := "Item Journal Line"."Unit Amount";
            //      "Item Journal Line".Modify(); */
            // end;
            trigger OnAfterGetRecord()
            var
                ItemJnlLine: Record "Item Journal Line";
            begin
                ItemJnlLine.Reset();
                ItemJnlLine.SetRange("Journal Template Name", "Journal Template Name");
                ItemJnlLine.SetRange("Journal Batch Name", "Journal Batch Name");
                ItemJnlLine.SetRange("Document No.", "Document No.");
                if WorkCenterNo <> '' then
                    ItemJnlLine.SetRange("No.", WorkCenterNo);
                ItemJnlLine.SetRange("Entry Type", ItemJnlLine."Entry Type"::Output);
                ItemJnlLine.SetAutoCalcFields("Cost Driver");
                ItemJnlLine.SetRange("Cost Driver", "Cost Driver"::Time);
                if ItemJnlLine.FindSet() then
                    repeat
                        ItemJnlLine.Validate("Total Hours", TotalHrs);
                        ItemJnlLine.Modify();
                    until ItemJnlLine.Next() = 0;
                /*  "Item Journal Line"."Total Hours" := TotalHrs;
                 "Item Journal Line".Amount := Round(("Item Journal Line"."Total Hours" * "Item Journal Line"."Std. Unit Cost" * "Item Journal Line"."Calc Perc"), 0.01);
                 "Item Journal Line".Validate(Amount);
                 "Item Journal Line"."Unit Cost" := "Item Journal Line"."Unit Amount";
                 "Item Journal Line".Modify(); */
            end;
        }
    }

    requestpage
    {
        layout
        {
            area(Content)
            {
                group(GroupName)
                {
                    field(TotalHrs; TotalHrs)
                    {
                        ApplicationArea = All;
                        Caption = 'Total Hours';
                        DecimalPlaces = 2 : 2;

                    }
                    field(WorkCenterNo; WorkCenterNo)
                    {
                        TableRelation = "Work Center";

                        ApplicationArea = All;
                        Caption = 'Work Center No.';
                    }
                }
            }
        }
    }

    var
        TotalHrs: Decimal;
        WorkCenterNo: Code[20];
}