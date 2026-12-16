tableextension 50401 "BankAccountLedgerEntry Ext" extends "Bank Account Ledger Entry"
{
    fields
    {
        field(50011; "Add Netchange"; Decimal)
        {
            DataClassification = ToBeClassified;
        }
        field(50012; "Add DebitUSD"; Decimal)
        {
            DataClassification = ToBeClassified;
        }
        field(50013; "Add CreditUsd"; Decimal)
        {
            DataClassification = ToBeClassified;
        }
    }


    keys
    {
        key(Cust0; "Bank Account No.", Open) { }
    }
}
