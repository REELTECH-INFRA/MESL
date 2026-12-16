tableextension 50405 "FixedAsset Ext" extends "Fixed Asset"
{
    fields
    {
        field(50000; Brand; Code[50])
        {
            DataClassification = ToBeClassified;
            
        }
        field(50010; Model; Code[50])
        {
            DataClassification = ToBeClassified;
        }
        field(50001; "No. 2"; Code[30])
        {
            DataClassification = ToBeClassified;
        }
        field(50002; "Acquisition Cost"; Decimal)
        {
            CalcFormula = Sum ("FA Ledger Entry".Amount WHERE ("FA No." = FIELD ("No."),
                                                              "FA Posting Type" = CONST ("Acquisition Cost"),
                                                              "FA Posting Date" = FIELD ("FA Posting Date Filter")));
            Editable = false;
            FieldClass = FlowField;
        }
        field(50003; "Acquisition Date"; Date)
        {
            CalcFormula = Lookup ("FA Depreciation Book"."Acquisition Date" WHERE ("FA No." = FIELD ("No.")));
            Editable = false;
            FieldClass = FlowField;
        }
        field(50004; "Depreciation Ending Date"; Date)
        {
            CalcFormula = Lookup ("FA Depreciation Book"."Depreciation Ending Date" WHERE ("FA No." = FIELD ("No.")));
            Editable = false;
            FieldClass = FlowField;
        }
        field(50005; "Book Value"; Decimal)
        {
            CalcFormula = Sum ("FA Ledger Entry".Amount WHERE ("FA No." = FIELD ("No."),
                                                              "Part of Book Value" = CONST (true),
                                                              "FA Posting Date" = FIELD ("FA Posting Date Filter")));
            Editable = false;
            FieldClass = FlowField;
        }
        field(50006; "No. of Depreciation Months"; Decimal)
        {
            DataClassification = ToBeClassified;
        }
        field(50007; "No. of Depreciation Years"; Decimal)
        {
            DataClassification = ToBeClassified;
        }
        field(50008; "Straight Line %"; Decimal)
        {
            CalcFormula = Lookup ("FA Depreciation Book"."Straight-Line %" WHERE ("FA No." = FIELD ("No.")));
            FieldClass = FlowField;
        }
        field(50009; "Accum Depreciation"; Decimal)
        {
            CalcFormula = Sum ("FA Ledger Entry".Amount WHERE ("FA No." = FIELD ("No."),
                                                              "FA Posting Type" = CONST (Depreciation),
                                                              "FA Posting Date" = FIELD ("FA Posting Date Filter")));
            Editable = false;
            FieldClass = FlowField;
        }
    }
}
