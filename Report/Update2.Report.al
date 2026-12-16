report 99003 Update2
{
    DefaultLayout = RDLC;
    RDLCLayout = './Report/Update2.rdlc';

    dataset
    {
        dataitem(Temp; "Temp")
        {

            trigger OnAfterGetRecord()
            begin
                /*GLEntry.SETRANGE(GLEntry."Document No.",Temp."Docn No");
                IF GLEntry.FIND('-') THEN
                  REPEAT
                    GLEntry.Description := Temp.Desc;
                    GLEntry.MODIFY;
                  UNTIL GLEntry.NEXT =0;
                  */

                VLE.SETRANGE("Document No.", Temp."Docn No");
                IF VLE.FIND('-') THEN
                    REPEAT
                        VLE.Description := Temp.Desc;
                        VLE.MODIFY;
                    UNTIL VLE.NEXT = 0;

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
        GLEntry: Record "G/L Entry";
        VLE: Record "Vendor Ledger Entry";
}

