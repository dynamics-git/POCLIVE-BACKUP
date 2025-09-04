page 50086 "Diversion Charges List Page"
{
    ApplicationArea = All;
    Caption = 'Diversion Charges List Page';
    PageType = List;
    SourceTable = "Diversion Charges";
    UsageCategory = Administration;

    layout
    {
        area(Content)
        {
            repeater(General)
            {
                field("Cargo location"; "Cargo location")
                {
                    ToolTip = 'Specifies the value of the Forwarding Agent field.', Comment = '%';
                    
                }
                // field("Location Code"; "Location Code")
                // {

                // }
                field("Bin Code"; "Bin Code")
                {
                    ToolTip = 'Specifies the value of the Currency Code field.', Comment = '%';
                    trigger OnValidate()
                    var
                        Diversion: Record "Diversion Charges";          
                    begin
                            Diversion.Reset();
                            Diversion.SetRange("Cargo location",rec."Cargo location");
                            Diversion.SetRange("Bin Code",rec."Bin Code");
                            if Diversion.FindSet() then 
                            Error('Cargo Location "%1" and Bin Code "%2" already exists',rec."Cargo location",rec."Bin Code");
                    end;
                }
                field("Currecny Code"; "Currecny Code")
                {
                    ToolTip = 'Specifies the value of the Charges field.', Comment = '%';
                }
                field(Charges; Rec.Charges)
                {
                    ToolTip = 'Specifies the value of the Charges field.', Comment = '%';
                }
            }
        }
    }
}
