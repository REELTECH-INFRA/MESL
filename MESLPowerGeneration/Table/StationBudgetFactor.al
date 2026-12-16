table 50109 "Station Budget Factor"
{
    Caption = 'Station Budget Factor';
    DataClassification = CustomerContent;
    LookupPageId = "Station Budget Factors";
    DrillDownPageId = "Station Budget Factors";

    fields
    {
        field(1; Year; Integer)
        {
            Caption = 'Year';
            TableRelation = "Generation Budget";
            NotBlank = true;
        }
        field(2; Month; Integer)
        {
            Caption = 'Month';
            MinValue = 1;
            MaxValue = 12;
            NotBlank = true;
        }
        field(3; Station; Text[50])
        {
            Caption = 'Station';
            TableRelation = Station.Name;
            NotBlank = true;
        }
        field(10; "Capacity Factor"; Decimal)
        {
            Caption = 'Capacity Factor';
            DecimalPlaces = 0 : 4;
            MinValue = 0;
            MaxValue = 1;

            trigger OnValidate()
            begin
                RecalculateBudgetLines();
            end;
        }
        field(11; "Load Factor"; Decimal)
        {
            Caption = 'Load Factor';
            DecimalPlaces = 0 : 4;
            MinValue = 0;
            MaxValue = 1;

            trigger OnValidate()
            begin
                RecalculateBudgetLines();
            end;
        }
    }

    keys
    {
        key(PK; Year, Month, Station)
        {
            Clustered = true;
        }
        key(StationMonth; Station, Year, Month)
        {
        }
    }

    trigger OnInsert()
    begin
        GenerationBudgetMgt.TestBudgetOpen(Year);
    end;

    trigger OnModify()
    begin
        GenerationBudgetMgt.TestBudgetOpen(Year);
    end;

    trigger OnDelete()
    begin
        GenerationBudgetMgt.TestBudgetOpen(Year);
    end;

    var
        GenerationBudgetMgt: Codeunit "Generation Budget Mgt.";

    local procedure RecalculateBudgetLines()
    begin
        GenerationBudgetMgt.TestBudgetOpen(Year);
        // Passes the new values, because this record is not saved yet.
        GenerationBudgetMgt.RecalculateStationMonth(Year, Month, Station, "Capacity Factor", "Load Factor");
    end;
}