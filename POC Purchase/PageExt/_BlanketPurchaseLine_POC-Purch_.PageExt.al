pageextension 50701 "BlanketPurchaseLine_POC-Purch" extends "Blanket Purchase Order Subform"
{
    layout
    {
        addafter("Location Code")
        {
            field("Specification ID"; Rec."Specification ID")
            {
                ApplicationArea = all;

                trigger OnLookup(var Text: Text): Boolean
                var
                    Specification: Record "Specification Header";
                begin
                    //Specification.Reset();
                    //if Specification.FindFirst() then begin
                    if Page.RunModal(Page::"Specification List", Specification) = Action::LookupOK then Rec."Specification ID" := Specification."Spec ID";
                    //end;
                end;
            }
        }
    }
}
