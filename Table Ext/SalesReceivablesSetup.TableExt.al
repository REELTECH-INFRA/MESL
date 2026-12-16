tableextension 50416 "SalesReceivablesSetup Ext" extends "Sales & Receivables Setup"
{
    fields
    {
        field(50000; "Royalty %"; Decimal)
        {
            DataClassification = ToBeClassified;
        }
        field(50001; "Royalty Payable Account"; Code[20])
        {
            DataClassification = ToBeClassified;
            TableRelation = "G/L Account";
        }
        field(50002; "Royalty COGS Account"; Code[20])
        {
            DataClassification = ToBeClassified;
            TableRelation = "G/L Account";
        }
        field(50003; "Post Royalty"; Boolean)
        {
            DataClassification = ToBeClassified;
        }
    }
}
