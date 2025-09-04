page 50161 "Bin Content API"
{
    APIGroup = 'poc';
    APIPublisher = 'tecsa';
    APIVersion = 'v1.0';
    Caption = 'BinContentAPI';
    DelayedInsert = true;
    EntityName = 'BinContentAPI';
    EntitySetName = 'BinContentAPIPage';
    PageType = API;
    SourceTable = "Bin Content";
    ODataKeyFields = SystemId;

    layout
    {
        area(content)
        {
            repeater(General)
            {
                field(systemId; Rec.SystemId)
                {
                    Caption = 'SystemId';
                }
                field("Location_Code"; "Location Code")
                {

                }
                field("Bin_Code"; "Bin Code")
                {
                    // Caption = 'Description';
                }
                field(Item_No; rec."Item No.")
                {
                    // Caption = 'Marking No.';
                }
                field("Unit_of_Measure_Code"; "Unit of Measure Code")
                {
                    // Caption = 'Marking No.';
                }
                field(Quantity; Quantity)
                {

                }


            }

        }
    }
}
