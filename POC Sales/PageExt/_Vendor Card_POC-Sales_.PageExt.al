pageextension 50005 "Vendor Card_POC-Sales" extends "Vendor Card"
{
    layout
    {
        addafter(General)
        {
            group(QC)
            {
                field("Rework Location"; "Rework Location") { ApplicationArea = all; }
            }
        }
        addafter("Purchaser Code")
        {
            field("Your Reference"; "Your Reference")
            {
                ApplicationArea = all;
            }
        }
        addafter(General)
        {
            group("POC-Sales")
            {
                field(Status; Rec.Status)
                {
                    ApplicationArea = All;
                }
                field("Valid From"; Rec."Valid From")
                {
                    ApplicationArea = All;
                }
                field("Co. Reg No"; Rec."Co. Reg No")
                {
                    ApplicationArea = All;
                }
                field("Order Type"; Rec."Order Type")
                {
                    ApplicationArea = All;
                }
                field("Delivery Method"; Rec."Delivery Method")
                {
                    ApplicationArea = All;
                }
            }
        }
    }
}
