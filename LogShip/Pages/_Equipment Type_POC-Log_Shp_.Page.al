page 50259 "Equipment Type_POC-Log_Shp"
{
    ApplicationArea = All;
    Caption = 'Equipment Type';
    PageType = List;
    SourceTable = "Equipment Type_POC-Log_Shp";
    UsageCategory = Lists;
    Editable = true;
    DelayedInsert = true;



    layout
    {
        area(content)
        {
            repeater(General)
            {
                field("Code"; Rec."Code")
                {
                    ToolTip = 'Specifies the value of the Code field.';
                    ApplicationArea = All;
                }
                field(Decsription; Rec.Decsription)
                {
                    ToolTip = 'Specifies the value of the Decsription field.';
                    ApplicationArea = All;
                }
                field(Type; Rec.Type)
                {
                    ToolTip = 'Specifies the value of the Type field.';
                    ApplicationArea = All;

                }
                field(DG; Rec.DG)
                {
                    ToolTip = 'Specifies the value of the DG field.';
                    ApplicationArea = All;
                }
            }
        }
    }
}
