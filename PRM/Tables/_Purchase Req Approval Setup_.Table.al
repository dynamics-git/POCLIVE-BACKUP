table 60003 "Purchase Req Approval Setup"
{
    Caption = 'Purchase Req Approval Setup';
    DataClassification = CustomerContent;

    fields
    {
        field(1; "User Id"; Code[50])
        {
            Caption = 'User ID';
            DataClassification = EndUserIdentifiableInformation;
            NotBlank = true;
            TableRelation = User."User Name";
            ValidateTableRelation = false;

            trigger OnValidate()
            var
                UserSelection: Codeunit "User Selection";
            begin
                UserSelection.ValidateUserName("User ID");
            end;
        }
        field(2; "Approver Id"; Code[50])
        {
            Caption = 'Approver ID';
            DataClassification = EndUserIdentifiableInformation;
            // TableRelation = "User Setup"."User ID";
            TableRelation = User."User Name";
            ValidateTableRelation = false;

            trigger OnValidate()
            begin
                if "Approver ID" = "User ID" then FieldError("Approver ID");
            end;
        }
        field(3; "Purchase Amount Approval Limit"; Integer)
        {
            BlankZero = true;
            Caption = 'Purchase Amount Approval Limit';

            trigger OnValidate()
            begin
                if "Unlimited Purchase Approval" and ("Purchase Amount Approval Limit" <> 0) then Error(Text003, FieldCaption("Purchase Amount Approval Limit"), FieldCaption("Unlimited Purchase Approval"));
                if "Purchase Amount Approval Limit" < 0 then Error(Text005);
            end;
        }
        field(4; "Unlimited Purchase Approval"; Boolean)
        {
            Caption = 'Unlimited Purchase Approval';

            trigger OnValidate()
            begin
                if "Unlimited Purchase Approval" then "Purchase Amount Approval Limit" := 0;
            end;
        }
        // field(5; Substitute; Code[50])
        // {
        //     Caption = 'Substitute';
        //     DataClassification = EndUserIdentifiableInformation;
        //     TableRelation = "User Setup"."User ID";
        //     trigger OnValidate()
        //     begin
        //         if Substitute = "User ID" then
        //             FieldError(Substitute);
        //     end;
        // }
        field(6; "Document Type"; Enum "Purchase Document Type")
        {
            Caption = 'Document Type';
        }
        field(7; "Approval Administrator"; Boolean)
        {
            Caption = 'Approval Administrator';
        }

        //120123
        field(8; Sequence; Integer)
        {
            Caption = 'Sequence';
        }
    }
    keys
    {
        key(PK; "User Id", "Approver Id", "Document Type", Sequence)
        {
            Clustered = true;
        }
    }
    var
        Text003: Label 'You cannot have both a %1 and %2. ';
        Text005: Label 'You cannot have approval limits less than zero.';
}
