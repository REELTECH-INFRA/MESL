tableextension 50404 "DetailedCustLedgEntry Ext" extends "Detailed Cust. Ledg. Entry"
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
        key(Cust0; "Ledger Entry Amount", "Cust. Ledger Entry No.", "Posting Date") { }
    }
}
