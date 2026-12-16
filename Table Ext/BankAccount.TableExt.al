tableextension 50400 "BankAccount Ext" extends "Bank Account"
{
    fields
    {
        field(50000; "No.2"; Code[20])
        {
            DataClassification = ToBeClassified;
        }
        field(50011; "Add Netchange"; Decimal)
        {
            CalcFormula = Sum ("G/L Entry"."Additional-Currency Amount" WHERE ("Source Type" = FILTER ("Bank Account"),
                                                                              "Source No." = FIELD ("No."),
                                                                              "Posting Date" = FIELD ("Date Filter"),
                                                                              "Global Dimension 1 Code" = FIELD ("Global Dimension 1 Filter"),
                                                                              "Global Dimension 2 Code" = FIELD ("Global Dimension 2 Filter")));
            FieldClass = FlowField;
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
}
