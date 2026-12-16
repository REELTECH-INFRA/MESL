table 50103 "Power Generation Header"
{
    Caption = 'Power Generation Header';
    DataClassification = CustomerContent;
    LookupPageId = "Power Generation List";
    DrillDownPageId = "Power Generation List";

    fields
    {
        field(1; "No."; Code[20])
        {
            Caption = 'No.';

            trigger OnValidate()
            var
                NoSeries: Codeunit "No. Series";
            begin
                if "No." <> xRec."No." then begin
                    PGSetup.Get();
                    NoSeries.TestManual(PGSetup."Generation Nos.");
                    "No. Series" := '';
                end;
            end;
        }
        field(2; "Generation Date"; Date)
        {
            Caption = 'Generation Date';

            trigger OnValidate()
            begin
                TestStatusOpen();
                CheckGenerationDate();
                CheckDuplicate();
                UpdateLines();
            end;
        }
        field(3; Station; Text[50])
        {
            Caption = 'Station';
            TableRelation = Station.Name;
            trigger OnValidate()
            begin
                TestStatusOpen();
                if (Station <> xRec.Station) and LinesExist() then
                    Error(StationChangeErr);
                CheckDuplicate();
            
         
            end;
        }
        field(4; Status; Enum "PG Document Status")
        {
            Caption = 'Status';
            Editable = false;
        }
        field(5; "Total Generated MWh"; Decimal)
        {
            Caption = 'Total Generated MWh';
            FieldClass = FlowField;
            CalcFormula = sum("Power Generation Line"."Generated MWh" where("Document No." = field("No.")));
            DecimalPlaces = 0 : 2;
            Editable = false;
        }
        field(6; "No. of Lines"; Integer)
        {
            Caption = 'No. of Lines';
            FieldClass = FlowField;
            CalcFormula = count("Power Generation Line" where("Document No." = field("No.")));
            Editable = false;
        }
        field(7; "No. Series"; Code[20])
        {
            Caption = 'No. Series';
            TableRelation = "No. Series";
            Editable = false;
        }
        field(8; "Created By"; Code[50])
        {
            Caption = 'Created By';
            DataClassification = EndUserIdentifiableInformation;
            Editable = false;
        }
        field(9; "Created At"; DateTime)
        {
            Caption = 'Created At';
            Editable = false;
        }
    }

    keys
    {
        key(PK; "No.")
        {
            Clustered = true;
        }
        key(DateStation; "Generation Date", Station)
        {
        }
    }

    trigger OnInsert()
    var
        NoSeries: Codeunit "No. Series";
    begin
        if "No." = '' then begin
            PGSetup.Get();
            PGSetup.TestField("Generation Nos.");
            "No. Series" := PGSetup."Generation Nos.";
            "No." := NoSeries.GetNextNo("No. Series", WorkDate());
        end;
        if "Generation Date" = 0D then
            "Generation Date" := WorkDate();
        "Created By" := CopyStr(UserId(), 1, MaxStrLen("Created By"));
        "Created At" := CurrentDateTime();
    end;

    trigger OnModify()
    begin
        TestStatusOpen();
    end;

    trigger OnDelete()
    var
        PowerGenerationLine: Record "Power Generation Line";
    begin
        TestStatusOpen();
        PowerGenerationLine.SetRange("Document No.", "No.");
        PowerGenerationLine.DeleteAll(false);
    end;

    trigger OnRename()
    begin
        Error(RenameErr, TableCaption());
    end;

    var
        PGSetup: Record "Power Generation Setup";
        StationChangeErr: Label 'Delete the lines before you change the station.';
        FutureDateErr: Label 'Generation Date %1 is in the future.', Comment = '%1 = Date';
        DuplicateOpenErr: Label 'Document %1 already exists for %2 on %3.', Comment = '%1 = Document No., %2 = Station, %3 = Date';
        DuplicatePostedErr: Label 'Posted document %1 already exists for %2 on %3.', Comment = '%1 = Posted Document No., %2 = Station, %3 = Date';
        RenameErr: Label 'You cannot rename a %1.', Comment = '%1 = Table caption';

    procedure TestStatusOpen()
    begin
        TestField(Status, Status::Open);
    end;

    procedure CheckGenerationDate()
    begin
        if "Generation Date" > Today() then
            Error(FutureDateErr, "Generation Date");
    end;

    /// <summary>Only one document, open or posted, per station per day.</summary>
    procedure CheckDuplicate()
    var
        OtherHeader: Record "Power Generation Header";
        PostedHeader: Record "Posted Power Gen. Header";
    begin
        if ("Generation Date" = 0D) or (Station = '') then
            exit;

        OtherHeader.SetFilter("No.", '<>%1', "No.");
        OtherHeader.SetRange("Generation Date", "Generation Date");
        OtherHeader.SetRange(Station, Station);
        if OtherHeader.FindFirst() then
            Error(DuplicateOpenErr, OtherHeader."No.", Station, "Generation Date");

        PostedHeader.SetRange("Generation Date", "Generation Date");
        PostedHeader.SetRange(Station, Station);
        if PostedHeader.FindFirst() then
            Error(DuplicatePostedErr, PostedHeader."No.", Station, "Generation Date");
    end;

    procedure LinesExist(): Boolean
    var
        PowerGenerationLine: Record "Power Generation Line";
    begin
        PowerGenerationLine.SetRange("Document No.", "No.");
        exit(not PowerGenerationLine.IsEmpty());
    end;

    /// <summary>Creates one line for every in-service turbine of the header's station that is not on the document yet.</summary>
    procedure GetTurbines()
    var
        GenerationUnit: Record "Generation Unit";
        PowerGenerationLine: Record "Power Generation Line";
        NewLine: Record "Power Generation Line";
        NextLineNo: Integer;
    begin
        TestStatusOpen();
        TestField(Station);
        TestField("Generation Date");

        PowerGenerationLine.SetRange("Document No.", "No.");
        if PowerGenerationLine.FindLast() then
            NextLineNo := PowerGenerationLine."Line No.";

        GenerationUnit.SetCurrentKey(Station, "Turbine Code");
        GenerationUnit.SetRange(Station, Station);
        GenerationUnit.SetRange("In Service", true);
        if GenerationUnit.FindSet() then
            repeat
                PowerGenerationLine.SetRange("Turbine Code", GenerationUnit."Turbine Code");
                if PowerGenerationLine.IsEmpty() then begin
                    NextLineNo += 10000;
                    NewLine.Init();
                    NewLine."Document No." := "No.";
                    NewLine."Line No." := NextLineNo;
                    NewLine.Validate("Turbine Code", GenerationUnit."Turbine Code");
                    NewLine.Insert(true);
                end;
            until GenerationUnit.Next() = 0;
    end;

    /// <summary>Copies the date to the lines and refreshes their capacity, since capacity depends on the date.</summary>
    local procedure UpdateLines()
    var
        PowerGenerationLine: Record "Power Generation Line";
    begin
        if "Generation Date" = xRec."Generation Date" then
            exit;
        PowerGenerationLine.SetRange("Document No.", "No.");
        if PowerGenerationLine.FindSet(true) then
            repeat
                PowerGenerationLine."Generation Date" := "Generation Date";
                PowerGenerationLine.UpdateCapacity();
                PowerGenerationLine.CheckCapacity();
                PowerGenerationLine.Modify(false);
            until PowerGenerationLine.Next() = 0;
    end;
}
