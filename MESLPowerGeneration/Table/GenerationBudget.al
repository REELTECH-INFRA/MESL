table 50110 "Generation Budget"
{
    Caption = 'Generation Budget';
    DataClassification = CustomerContent;
    LookupPageId = "Generation Budgets";
    DrillDownPageId = "Generation Budgets";

    fields
    {
        field(1; Year; Integer)
        {
            Caption = 'Year';
            MinValue = 2000;
            MaxValue = 2100;
            NotBlank = true;
        }
        field(2; Description; Text[100])
        {
            Caption = 'Description';
        }
        field(3; Status; Enum "PG Budget Status")
        {
            Caption = 'Status';
            Editable = false;
        }
        field(4; "Total Budget MWh"; Decimal)
        {
            Caption = 'Total Budget MWh';
            FieldClass = FlowField;
            CalcFormula = sum("Generation Budget Entry"."Budget MWh" where(Year = field(Year)));
            DecimalPlaces = 0 : 0;
            Editable = false;
        }
        field(5; "No. of Lines"; Integer)
        {
            Caption = 'No. of Lines';
            FieldClass = FlowField;
            CalcFormula = count("Generation Budget Entry" where(Year = field(Year)));
            Editable = false;
        }
        field(6; "Approved By"; Code[50])
        {
            Caption = 'Approved By';
            DataClassification = EndUserIdentifiableInformation;
            Editable = false;
        }
        field(7; "Approved At"; DateTime)
        {
            Caption = 'Approved At';
            Editable = false;
        }
    }

    keys
    {
        key(PK; Year)
        {
            Clustered = true;
        }
    }

    trigger OnInsert()
    begin
        if Description = '' then
            Description := StrSubstNo(DefaultDescriptionTxt, Year);
    end;

    trigger OnDelete()
    var
        GenerationBudgetEntry: Record "Generation Budget Entry";
        StationBudgetFactor: Record "Station Budget Factor";
    begin
        TestField(Status, Status::Open);
        GenerationBudgetEntry.SetRange(Year, Year);
        GenerationBudgetEntry.DeleteAll();
        StationBudgetFactor.SetRange(Year, Year);
        StationBudgetFactor.DeleteAll();
    end;

    trigger OnRename()
    begin
        Error(RenameErr);
    end;

    var
        DefaultDescriptionTxt: Label 'Power Generation Budget %1', Comment = '%1 = Year';
        RenameErr: Label 'You cannot change the year of a budget. Create a new budget instead.';
}