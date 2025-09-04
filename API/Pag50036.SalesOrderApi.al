page 50036 SalesOrderApi
{
    APIGroup = 'poc';
    APIPublisher = 'tecsa';
    APIVersion = 'v1.0';
    Caption = 'salesOrderApi';
    DelayedInsert = true;
    EntityName = 'SalesOrder';
    EntitySetName = 'SalesOrders';
    PageType = API;
    SourceTable = "Sales Header";
    ODataKeyFields = SystemId;
    ModifyAllowed = true;


    layout
    {
        area(content)
        {
            repeater(General)
            {
                field(Id; Rec.SystemId)
                {
                    Caption = 'SystemId';
                }
                field(no; Rec."No.")
                {
                    Caption = 'No.';
                }
                field(rspoCertificationNo; Rec."RSPO Certification No.")
                {
                    Caption = 'RSPO Certification No.';
                }
                field(rspoExpiryDate; Rec."RSPO Expiry Date")
                {
                    Caption = 'RSPO Expiry Date';
                }
                field(packingDescription; Rec."Packing Description")
                {
                    Caption = 'Packing Description';
                }

                field(markingNo; Rec."Marking No.")
                {
                    Caption = 'Marking No.';
                }
                field(Liquid; Rec.Liquid)
                {
                    ApplicationArea = All;
                }
                field(Loose; Rec.Loose)
                {
                    ApplicationArea = All;
                }
                field(Palatalized; Rec.Palatalized)
                {
                    ApplicationArea = All;
                }

                part(markingLines; "Marking Subpage_POC-Sales")
                {
                    SubPageLink = "Marking No." = field("Marking No.");
                    ApplicationArea = All;
                    EntityName = 'Markingline';
                    EntitySetName = 'markingLines';

                }
            }
        }

    }
    var
}
