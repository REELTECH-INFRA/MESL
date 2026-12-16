report 90005 UpdateGL
{
    DefaultLayout = RDLC;
    RDLCLayout = './Report/UpdateGL.rdlc';

    dataset
    {
        dataitem("G/L Entry"; "G/L Entry")
        {
            DataItemTableView = WHERE ("G/L Account No."=CONST('1200002-3'),
                                      "Source Type"=CONST("Bank Account"),
                                      "Source No."=CONST('BK0026'));

            trigger OnAfterGetRecord()
            begin
                "G/L Entry"."G/L Account No." := '1200002-2';
                "G/L Entry".MODIFY;
            end;
        }
    }

    requestpage
    {

        layout
        {
        }

        actions
        {
        }
    }

    labels
    {
    }
}

