table 50023 "Salary Step/Notch Transactions"
{
    // DrillDownPageID = 39005534; -- page 39005534 
    // LookupPageID = 39005534; -- page 39005534 
    fields
    {
        field(1; "Salary Grade"; Code[100])
        {
            TableRelation = "Salary Grades"."Salary Grade";
        }
        field(2; "Salary Step/Notch"; Code[100])
        {
            TableRelation = "Salary Notch"."Salary Notch" WHERE("Salary Grade" = FIELD("Salary Grade"));
        }
        field(3; "Transaction Code"; Code[100])
        {
            TableRelation = "prTransaction Codes"."Transaction Code";

            trigger OnValidate()
            begin
                if Trans.Get("Transaction Code") then begin
                    "Transaction Name" := Trans."Transaction Name";
                    "Transaction Type" := Trans."Transaction Type";
                    Frequency := Trans.Frequency;
                    Formula := Trans.Formula;
                end;
            end;
        }
        field(4; "Transaction Name"; Text[100])
        {
        }
        field(5; "Transaction Type"; Option)
        {
            OptionMembers = Income,Deduction;
        }
        field(6; Amount; Decimal)
        {

            trigger OnValidate()
            begin
                "Annual Amount" := Amount * 12;
            end;
        }
        field(7; "% of Basic Pay"; Decimal)
        {
        }
        field(8; Formula; Code[100])
        {
        }
        field(9; "Entry No"; Integer)
        {
            AutoIncrement = true;
        }
        field(10; "Annual Amount"; Decimal)
        {

            trigger OnValidate()
            begin
                if "Annual Amount" > 0 then
                    Amount := "Annual Amount" / 12;
            end;
        }
        field(11; Frequency; Option)
        {
            Description = 'Fixed,Varied,Quarterly,Annual';
            OptionMembers = "Fixed",Varied,Quarterly,Annual;
        }
    }

    keys
    {
        key(Key1; "Salary Grade", "Salary Step/Notch", "Entry No")
        {
            Clustered = true;
        }
    }

    fieldgroups
    {
    }

    var
        Trans: Record "prTransaction Codes";
}

