table 50254 "Booking Field His_POC-Log_Shp"
{
    Caption = 'Booking Field History';
    DataClassification = CustomerContent;

    fields
    {
        field(1; "Entry No."; Integer)
        {
            Caption = 'Entry No.';
            AutoIncrement = true;
        }
        field(2; "Booking No."; Code[20])
        {
            Caption = 'Booking No.';
        }
        field(3; "Vessel No."; Code[20])
        {
            Caption = 'Vessel No.';
        }
        field(4; "Updated Date & Time"; DateTime)
        {
            Caption = 'Updated Date & Time';
        }
        field(5; "Updated by (User ID)"; Code[20])
        {
            Caption = 'Updated by (User ID)';
        }
        field(6; "Type"; Option)
        {
            Caption = 'Type';
            OptionMembers = "Mother Vessel","Feeder Vessel","ETA Port of Discharge","Vessel Closing ETA Port of Loading","SI Cut Off","BL/AMS/ENS Cut Off","VGM Cut Off","Transhipment Date";
        }
    }
    keys
    {
        key(PK; "Entry No.")
        {
            Clustered = true;
        }
    }
}
