report 50029 UpdateGLDesc
{
    DefaultLayout = RDLC;
    RDLCLayout = './Report/UpdateGLDesc.rdlc';
    Permissions = TableData "G/L Entry" = rimd;

    dataset
    {
        dataitem("G/L Entry"; "G/L Entry")
        {
            DataItemTableView = WHERE ("Entry No." = FILTER (601130 | 601090 | 601086 | 601083 | 601080 | 601077 | 601073));

            trigger OnAfterGetRecord()
            begin
                "G/L Entry".Description := 'JANUARY 2025 INVOICE';
                "G/L Entry".Modify;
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

