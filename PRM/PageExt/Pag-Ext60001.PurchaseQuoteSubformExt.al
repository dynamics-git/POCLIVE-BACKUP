pageextension 60001 "Purchase Quote Subform Ext" extends "Purchase Quote Subform"
{
    layout
    {
        //TMY/Samia//241123//POC Bug Tracking-v1.0
        addafter(Description)
        {
            field("Spec Info"; Rec."Spec Info")
            {
                ApplicationArea = all;
            }
        }
        addafter("Unit of Measure")
        {
            field("Expected Date"; rec."Expected Date")
            {
                ApplicationArea = all;
                trigger OnValidate()
                begin
                    rec."Expected Receipt Date" := rec."Expected Date";
                    rec.Modify();
                end;
            }
        }

    }
}
