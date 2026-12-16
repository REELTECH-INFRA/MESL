report 80006 ModifySO1
{
    DefaultLayout = RDLC;
    RDLCLayout = './Report/ModifySO1.rdlc';

    dataset
    {
        dataitem("Sales Header"; "Sales Header")
        {

            trigger OnAfterGetRecord()
            begin
                //"Sales Header"."Posting No." := '';
                //MODIFY
            end;
        }
        dataitem(DataItem2; "Customer")
        {

            trigger OnAfterGetRecord()
            begin
                //Customer.VALIDATE("Location Code",Customer."Global Dimension 1 Code");
                //Customer.MODIFY;
            end;
        }
        dataitem("Sales Line"; "Sales Line")
        {

            trigger OnAfterGetRecord()
            begin
                //"Sales Line"."Gen. Prod. Posting Group" := 'MISC';
                //"Sales Line".MODIFY;
            end;
        }
        dataitem("Gen. Journal Line"; "Gen. Journal Line")
        {

            trigger OnAfterGetRecord()
            begin
                IF "Gen. Journal Line"."External Document No." = '' THEN BEGIN
                    "Gen. Journal Line"."External Document No." := "Gen. Journal Line"."Document No.";
                    "Gen. Journal Line".MODIFY;
                END;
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

