tableextension 50421 "SalesInvoiceLine Ext" extends "Sales Invoice Line"
{
    fields
    {
        field(50001; "Royalty %"; Decimal)
        {
            DataClassification = ToBeClassified;
            Editable = false;
        }
        field(50002; "Royalty Amount"; Decimal)
        {
            DataClassification = ToBeClassified;
            Editable = false;
        }
        field(50003; "Post Royalty"; Boolean)
        {
            DataClassification = ToBeClassified;
        }
        field(50004; "Royalty Payable Account"; Code[20])
        {
            DataClassification = ToBeClassified;
            TableRelation = "G/L Account";
        }
        field(50005; "Royalty COGS Account"; Code[20])
        {
            DataClassification = ToBeClassified;
            TableRelation = "G/L Account";
        }
    }


    // keys
    // {
    //     key(Cust0; "Sell-to Customer No.", Type, "Document No.") { }
    // }
}
