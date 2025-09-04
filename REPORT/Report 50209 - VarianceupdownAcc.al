report 50209 "Variance up & down Acc"
{
    ApplicationArea = All;
    Caption = 'Variance up & down Acc';
    UsageCategory = ReportsAndAnalysis;
    RDLCLayout = './Report/Report 50209 - Variance up & down Acc.rdl';
    dataset
    {
        dataitem(GLEntry; "G/L Entry")
        {
            RequestFilterFields = "G/L Account No.", "Posting Date";
            CalcFields = "Shortcut Dimension 7 Code";

            column(COMPANYNAME; COMPANYPROPERTY.DisplayName())
            {
            }
            column(GLAccountNo; "G/L Account No.")
            {
            }
            column(ShortcutDimension7Code; "Shortcut Dimension 7 Code")
            {
            }
            column(Amount; Amount)
            {

            }
            column(filters; GLEntry.GetFilter("Posting Date")) { }
            column(Ref_ID; Ref_ID) { }
            column(Itemname; Itemname) { }
            trigger OnAfterGetRecord()
            begin
                if "Shortcut Dimension 7 Code" = '' then
                    CurrReport.Skip();
                Clear(Ref_ID);
                Clear(Itemname);
                If ItemRec.Get("Shortcut Dimension 7 Code") then begin
                    Itemname := ItemRec.Description;
                    Ref_ID := ItemRec."REFERENCE ID";
                end;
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
        ItemRec: Record Item;
        Itemname, Ref_ID : Text;
}
