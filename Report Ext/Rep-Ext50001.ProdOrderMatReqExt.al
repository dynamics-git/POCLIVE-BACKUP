reportextension 50001 "Prod. Order - Mat. Req Ext" extends "Prod. Order - Mat. Requisition"
{
    dataset
    {
        add("Production Order")
        {
            column(Batch_No_; "Batch No.") { }
            column(SalesOrderNos; SalesOrderNos) { }

        }
        modify("Production Order")
        {
            trigger OnAfterAfterGetRecord()
            var
                SCH: Record "SalesCall-offHdr_POC-Log_Shp";
            begin
                Clear(SalesOrderNos);
                SCH.Reset();
                SCH.SetRange("Prod. Order No.", "Production Order"."No.");
                if SCH.FindSet() then begin
                    repeat
                        if PrevSalesOrderNos = '' then
                            SalesOrderNos := SCH."Sales Order No."
                        else
                            if PrevSalesOrderNos <> SCH."Sales Order No." then
                                SalesOrderNos := SalesOrderNos + ',' + SCH."Sales Order No.";
                        PrevSalesOrderNos := SCH."Sales Order No."
                    until SCH.Next() = 0;
                end;
            end;
        }


    }
    var
        PrevSalesOrderNos: Code[20];
        SalesOrderNos: Text[1080];

}
