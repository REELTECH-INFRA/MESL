report 80018 "Create Sales1"
{
    DefaultLayout = RDLC;
    RDLCLayout = './Report/CreateSales1.rdlc';

    dataset
    {
        dataitem(DataItem1; "Sales Entries Header1")
        {

            trigger OnAfterGetRecord()
            begin
                Window.OPEN(
                   '#1#################################\\' +
                   Text001);

                Window.UPDATE(1);

                SalesHeader.INIT;
                SalesHeader."Document Type" := SalesHeader."Document Type"::"Credit Memo";
                //SalesSetup.GET;
                //DocNo := NoSeriesMgt.GetNextNo(SalesSetup."Invoice Nos.",TODAY,TRUE);
                SalesHeader.VALIDATE(SalesHeader."No.", DataItem1."Transaction ID");
                SalesHeader.INSERT(TRUE);
                SalesHeader.VALIDATE(SalesHeader."Posting No.", SalesHeader."No.");
                SalesHeader.VALIDATE(SalesHeader."Sell-to Customer No.", DataItem1."Customer No");
                SalesHeader.VALIDATE(SalesHeader."Order Date", DataItem1."Transaction Date");
                SalesHeader.VALIDATE(SalesHeader."Posting Date", DataItem1."Transaction Date");
                SalesHeader.VALIDATE(SalesHeader."External Document No.", DataItem1."Transaction No.");
                SalesHeader.VALIDATE(SalesHeader."Posting Description", DataItem1.Memo);
                SalesHeader.VALIDATE("Shipment Date", DataItem1."Shipment Date");
                //SalesHeader.VALIDATE("Work Description","Sales Entries Header1".Memo);
                //SalesHeader.VALIDATE("Location Code","prEmployee Transactions"."Transaction Name");
                // SalesHeader.VALIDATE("Shortcut Dimension 1 Code","Transaction Name");
                SalesHeader.MODIFY(TRUE);

                LineNo := 0;
                SalesLine.INIT;
                SalesEntries.SETRANGE(SalesEntries."Transaction ID", SalesHeader."No.");
                IF SalesEntries.FIND('-') THEN BEGIN
                    REPEAT
                        SalesLine."Document Type" := SalesLine."Document Type"::"Credit Memo";
                        SalesLine."Document No." := SalesHeader."No.";
                        LineNo := LineNo + 10000;
                        SalesLine."Line No." := LineNo;
                        SalesLine.INSERT(TRUE);
                        SalesLine.VALIDATE(SalesLine."Sell-to Customer No.", SalesHeader."Sell-to Customer No.");
                        SalesLine.VALIDATE(Type, SalesEntries.Type);
                        SalesLine.VALIDATE(SalesLine."No.", SalesEntries."Item Code");
                        //SalesLine.VALIDATE("Location Code" , SalesEntries."Period Month");
                        SalesLine.VALIDATE(Quantity, SalesEntries.Quantity);
                        SalesLine.VALIDATE("Unit Price", SalesEntries."Unit Price");
                        SalesLine.VALIDATE(SalesLine."VAT Bus. Posting Group", 'NOVAT');
                        SalesLine.VALIDATE(SalesLine."VAT Prod. Posting Group", 'NOVAT');
                        SalesLine.VALIDATE("Shipment Date", SalesEntries."Shipment Date");
                        SalesLine.MODIFY(TRUE);

                    UNTIL SalesEntries.NEXT = 0;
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

    var
        Cust: Record Customer;
        SalesSetup: Record "Sales & Receivables Setup";
        NoSeriesMgt: Codeunit "No. Series";
        LineNo: Integer;
        SalesHeader: Record "Sales Header";
        SalesLine: Record "Sales Line";
        DocNo: Code[20];
        Window: Dialog;
        SalesEntries: Record "Sales Entries1";
        Text001: Label 'Generating Sales Order    #1######';
        SalesEntries2: Record "Sales Entries1";
}

