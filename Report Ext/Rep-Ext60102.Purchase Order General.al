reportextension 60102 "Purchase Order general Rep" extends Order
{
    dataset
    {
        // Add changes to dataitems and columns here
    }
    
    requestpage
    {
        // Add changes to the requestpage here
    }
    
    rendering
    {
        layout("Purchase Order General")
        {
            Type = RDLC;
            LayoutFile = './src/RDLC/Order General.rdlc';
            
        }
    }
}