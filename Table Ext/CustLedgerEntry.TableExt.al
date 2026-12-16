tableextension 50402 "CustLedgerEntry Ext" extends "Cust. Ledger Entry"
{
    fields
    {
        field(50012; Recipient; Code[30])
        {
            DataClassification = ToBeClassified;
        }
    }


    keys
    {
        key(Cust0; "Customer No.", "Currency Code", "Posting Date") { }
        key(Cust1; "Customer No.", "Global Dimension 1 Code", "Global Dimension 2 Code", "Posting Date", "Currency Code") { }
        key(Cust2; "Customer No.", Open, "Global Dimension 1 Code", "Global Dimension 2 Code", Positive, "Due Date", "Currency Code") { }
        key(Cust3; "Customer No.", Open, Positive, "Calculate Interest", "Due Date") { }
        key(Cust4; "Document Type", "Customer No.", "Global Dimension 1 Code", "Global Dimension 2 Code", "Posting Date", "Currency Code") { }
        key(Cust5; Open, "Global Dimension 1 Code", "Global Dimension 2 Code", "Due Date") { }
    }
}
