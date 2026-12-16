report 50028 UpdateDb
{
    DefaultLayout = RDLC;
    RDLCLayout = './Report/UpdateDb.rdlc';
    Permissions = TableData "Sales Invoice Header" = rimd,
                  TableData "Sales Invoice Line" = rimd;

    dataset
    {
        dataitem("G/L Account"; "G/L Account")
        {

            trigger OnAfterGetRecord()
            begin
                "G/L Account"."Exchange Rate Adjustment" := "G/L Account"."Exchange Rate Adjustment"::"No Adjustment";
                Modify;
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

