report 90004 UpdateGL2
{
    DefaultLayout = RDLC;
    RDLCLayout = './Report/UpdateGL2.rdlc';

    dataset
    {
        dataitem("Gen. Journal Line"; "Gen. Journal Line")
        {

            trigger OnAfterGetRecord()
            begin
                "Gen. Journal Line"."VAT Bus. Posting Group" := '';
                "Gen. Journal Line".MODIFY;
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

