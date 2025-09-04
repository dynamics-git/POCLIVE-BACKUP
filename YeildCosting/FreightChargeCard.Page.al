page 50019 "Freight Charge"
{
    PageType = Document;
    SourceTable = "Freight Charge Header";
    Caption = 'Freight Charge';

    layout
    {
        area(Content)
        {
            group(GroupName)
            {

                field("Code"; Rec."Code")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Code field.';
                }
                field("Trip Plan No"; Rec."Trip Plan No")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Trip Plan No field.';
                    TableRelation = "Sales Trip Plan Header";
                }
                field("Document Date"; Rec."Document Date")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Document Date field.';
                }

            }
            part(Lines; "Charges Sub Form_POC-Sales")
            {
                Caption = 'Charge Lines';
                ApplicationArea = All;
                UpdatePropagation = Both;
                SubPageLink = "Document No." = field(Code);

            }
        }
    }

    actions
    {
        area(Processing)
        {
            action(ActionName)
            {
                ApplicationArea = All;

                trigger OnAction()
                begin

                end;
            }
        }
    }

    var
        myInt: Integer;
}