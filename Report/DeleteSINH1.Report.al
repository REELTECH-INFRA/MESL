report 80019 "Delete SINH1"
{
    DefaultLayout = RDLC;
    RDLCLayout = './Report/DeleteSINH1.rdlc';

    dataset
    {
        dataitem(DataItem2; "Sales Header")
        {

            trigger OnAfterGetRecord()
            begin
                DELETE;
            end;
        }
        dataitem(DataItem1; "Sales Line")
        {

            trigger OnAfterGetRecord()
            begin
                DELETE;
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

