tableextension 50428 "Customer Ext" extends Customer
{
    fields
    {
        field(50000; "Created Date"; Date)
        {
            DataClassification = ToBeClassified;
        }
        field(50001; "Created Time"; Time)
        {
            DataClassification = ToBeClassified;
        }
        field(50002; "Open Date"; Date)
        {
            DataClassification = ToBeClassified;
        }
        field(50003; "Royalty %"; Decimal)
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
}
