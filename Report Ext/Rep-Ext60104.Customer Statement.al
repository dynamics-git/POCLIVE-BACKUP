reportextension 60104 "Standard Statement Custom" extends "Standard Statement"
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
        layout("Standard Statement Custom")
        {
            Type = Word;
            LayoutFile = './Report Ext Layouts/StandardStatementCustom.docx';
        }

    }
}