table 50257 "Equipment Type_POC-Log_Shp"
{
    Caption = 'Equipment Type_POC-Log_Shp';
    DrillDownPageId ="Equipment Type_POC-Log_Shp";
    DataCaptionFields = Code,Decsription,Type,DG;
    // DataClassification = CustomerContent;
    // DataPerCompany = false;

    fields
    {
        field(1; "Code"; Code[20])
        {
            Caption = 'Code';
            DataClassification = ToBeClassified;
            Access = Public;

        }
        field(2; Decsription; Text[50])
        {
            Caption = 'Decsription';
            DataClassification = ToBeClassified;
            Access = Public;

        }
        field(3; Type; Option)
        {
            Caption = 'Type';
            OptionMembers = " ","Isotank","Flexitank","Container","Chartered Lorry","Lorry","Tanker","Flexibags";
            DataClassification = ToBeClassified;
            Access = Public;


        }
        field(4; DG; Boolean)
        {
            Caption = 'DG';
            DataClassification = ToBeClassified;
            Access = Public;


        }
    }
    keys
    {
        // key(PK; "Code")
        // {
        //     Clustered = false;

        // }


    }
    fieldgroups
    {
        fieldgroup(dropdown; Code, Decsription, Type, DG)
        {

        }
        // fieldgroup(Brick; Code, Decsription, Type, DG)
        // {

        // }
    }

}
