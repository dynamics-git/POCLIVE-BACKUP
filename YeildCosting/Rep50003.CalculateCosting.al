report 50003 "Calculate Costing %"
{
    Caption = 'Calculate Costing %';
    ProcessingOnly = true;
    dataset
    {
        dataitem(MonthlyCostSheetLine; "Monthly Cost Sheet Line")
        {
            RequestFilterFields = "Document No.", Month, Year;

            trigger OnAfterGetRecord()
            var
                MCSL: Record "Monthly Cost Sheet Line";
                // MCSL2: Record "Monthly Cost Sheet Line";
                // MCSL3: Record "Monthly Cost Sheet Line" temporary;
                TotalWA: Decimal;
            begin
                Clear(TotalWA);
                // Clear(PrevDocNo);
                if (PrevDocNo = "Document No.") and (PrevDocNo <> '') then
                    exit;
                MCSL.Reset();
                MCSL.SetRange("Document No.", "Document No.");
                MCSL.SetRange(Year, Year);
                MCSL.SetRange(Month, Month);
                MCSL.SetRange("Output Type", 'Finished');
                if MCSL.FindSet() then
                    repeat
                        TotalWA += MCSL."Weighted Average";
                    until MCSL.Next() = 0;

                MCSL.Reset();
                MCSL.SetRange("Document No.", "Document No.");
                MCSL.SetRange(Year, Year);
                MCSL.SetRange(Month, Month);
                if MCSL.FindSet() then
                    repeat
                        if TotalWA <> 0 then begin
                            MCSL."Costing %" := (MCSL."Weighted Average" / TotalWA);
                            MCSL."Calculated Cost" := MCSL."Costing %";
                        end;
                        if MCSL."Output Type" = 'RESIDUE' then begin
                            MCSL."Costing %" := 0;
                            MCSL."Calculated Cost" := 0;
                        end;
                        if MCSL."Output Type" = 'RAW MAT' then begin
                            MCSL."Costing %" := 0;
                            MCSL."Calculated Cost" := 0;
                        end;
                        MCSL.Modify();
                    until MCSL.Next() = 0;
                PrevDocNo := "Document No.";
            end;

            trigger OnPreDataItem()
            begin
                if MonthlyCostSheetLine.GetFilter(Month) = '' then
                    Error('Please select the month');
                if MonthlyCostSheetLine.GetFilter(Year) = '' then
                    Error('Please select the year');
            end;

            trigger OnPostDataItem()
            begin
                Message('Costing % has been calculated');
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
                }
            }
        }
        actions
        {
            area(Processing)
            {
            }
        }
    }
    var
        PrevDocNo: Code[20];
}
