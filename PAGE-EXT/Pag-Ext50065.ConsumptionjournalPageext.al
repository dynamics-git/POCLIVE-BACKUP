pageextension 50065 "Consumption journal Page ext" extends "Consumption Journal"
{

    layout
    {
        addafter("Item No.")
        {
            field("Source No."; "Source No.")
            {
                ApplicationArea = ALL;
            }
        }
 
    }

}
