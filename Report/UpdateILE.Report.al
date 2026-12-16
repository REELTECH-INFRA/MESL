report 70001 UpdateILE
{
    DefaultLayout = RDLC;
    RDLCLayout = './Report/UpdateILE.rdlc';

    dataset
    {
        dataitem("Purch. Rcpt. Header"; "Purch. Rcpt. Header")
        {

            trigger OnAfterGetRecord()
            begin
                ILE.SETRANGE(ILE."Document No.", "Purch. Rcpt. Header"."No.");
                IF ILE.FINDSET THEN
                    REPEAT
                        ILE."SRA No" := "Purch. Rcpt. Header"."SRA No";
                        ILE.MODIFY;
                    UNTIL ILE.NEXT = 0;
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

    var
        PurchInv: Record "Purch. Rcpt. Header";
        ILE: Record "Item Ledger Entry";
}

