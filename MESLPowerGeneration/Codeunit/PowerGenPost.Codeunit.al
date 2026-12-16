codeunit 50101 "Power Gen.-Post"
{
    TableNo = "Power Generation Header";

    trigger OnRun()
    var
        PowerGenerationHeader: Record "Power Generation Header";
    begin
        PowerGenerationHeader.Copy(Rec);
        Post(PowerGenerationHeader);
        Rec := PowerGenerationHeader;
    end;

    var
        PostedDocumentNo: Code[20];

    /// <summary>Releases the document if it is open, copies it to the posted tables, writes one ledger entry per line and deletes the open document.</summary>
    procedure Post(var PowerGenerationHeader: Record "Power Generation Header")
    var
        PGSetup: Record "Power Generation Setup";
        PowerGenerationLine: Record "Power Generation Line";
        PostedPowerGenHeader: Record "Posted Power Gen. Header";
        PowerGenRelease: Codeunit "Power Gen.-Release";
        NoSeries: Codeunit "No. Series";
    begin
        PowerGenRelease.Release(PowerGenerationHeader);

        PGSetup.Get();
        PGSetup.TestField("Posted Generation Nos.");
        PostedDocumentNo := NoSeries.GetNextNo(PGSetup."Posted Generation Nos.", PowerGenerationHeader."Generation Date");

        PostedPowerGenHeader.Init();
        PostedPowerGenHeader."No." := PostedDocumentNo;
        PostedPowerGenHeader."Generation Date" := PowerGenerationHeader."Generation Date";
        PostedPowerGenHeader.Station := PowerGenerationHeader.Station;
        PostedPowerGenHeader."No. Series" := PGSetup."Posted Generation Nos.";
        PostedPowerGenHeader."Created By" := PowerGenerationHeader."Created By";
        PostedPowerGenHeader."Created At" := PowerGenerationHeader."Created At";
        PostedPowerGenHeader."Pre-Assigned No." := PowerGenerationHeader."No.";
        PostedPowerGenHeader."Posted By" := CopyStr(UserId(), 1, MaxStrLen(PostedPowerGenHeader."Posted By"));
        PostedPowerGenHeader."Posted At" := CurrentDateTime();
        PostedPowerGenHeader.Insert();

        PowerGenerationLine.SetRange("Document No.", PowerGenerationHeader."No.");
        if PowerGenerationLine.FindSet() then
            repeat
                InsertPostedLine(PowerGenerationLine, PostedPowerGenHeader);
                InsertLedgerEntry(PowerGenerationLine, PostedPowerGenHeader);
            until PowerGenerationLine.Next() = 0;

        PowerGenerationLine.DeleteAll(false);
        PowerGenerationHeader.Delete(false);
    end;

    procedure GetPostedDocumentNo(): Code[20]
    begin
        exit(PostedDocumentNo);
    end;

    local procedure InsertPostedLine(PowerGenerationLine: Record "Power Generation Line"; PostedPowerGenHeader: Record "Posted Power Gen. Header")
    var
        PostedPowerGenLine: Record "Posted Power Gen. Line";
    begin
        PostedPowerGenLine.Init();
        PostedPowerGenLine."Document No." := PostedPowerGenHeader."No.";
        PostedPowerGenLine."Line No." := PowerGenerationLine."Line No.";
        PostedPowerGenLine."Turbine Code" := PowerGenerationLine."Turbine Code";
        PostedPowerGenLine.Station := PowerGenerationLine.Station;
        PostedPowerGenLine."Generation Date" := PostedPowerGenHeader."Generation Date";
        PostedPowerGenLine."Hourly Capacity (MWh)" := PowerGenerationLine."Hourly Capacity (MWh)";
        PostedPowerGenLine."Daily Capacity (MWh)" := PowerGenerationLine."Daily Capacity (MWh)";
        PostedPowerGenLine."Generated MWh" := PowerGenerationLine."Generated MWh";
        PostedPowerGenLine."Hours on Line" := PowerGenerationLine."Hours on Line";
        PostedPowerGenLine.Remarks := PowerGenerationLine.Remarks;
        PostedPowerGenLine."Dimension Set ID" := PowerGenerationLine."Dimension Set ID";
        PostedPowerGenLine.Insert();
    end;

    local procedure InsertLedgerEntry(PowerGenerationLine: Record "Power Generation Line"; PostedPowerGenHeader: Record "Posted Power Gen. Header")
    var
        GenerationLedgerEntry: Record "Generation Ledger Entry";
    begin
        GenerationLedgerEntry.Init();
        GenerationLedgerEntry."Entry No." := 0; // AutoIncrement assigns the number
        GenerationLedgerEntry."Posting Date" := PostedPowerGenHeader."Generation Date";
        GenerationLedgerEntry."Document No." := PostedPowerGenHeader."No.";
        GenerationLedgerEntry."Document Line No." := PowerGenerationLine."Line No.";
        GenerationLedgerEntry."Turbine Code" := PowerGenerationLine."Turbine Code";
        GenerationLedgerEntry.Station := PowerGenerationLine.Station;
        GenerationLedgerEntry."Generated MWh" := PowerGenerationLine."Generated MWh";
        GenerationLedgerEntry."Hours on Line" := PowerGenerationLine."Hours on Line";
        GenerationLedgerEntry."Hourly Capacity (MWh)" := PowerGenerationLine."Hourly Capacity (MWh)";
        GenerationLedgerEntry."Daily Capacity (MWh)" := PowerGenerationLine."Daily Capacity (MWh)";
        GenerationLedgerEntry.Remarks := PowerGenerationLine.Remarks;
        GenerationLedgerEntry."User ID" := CopyStr(UserId(), 1, MaxStrLen(GenerationLedgerEntry."User ID"));
        GenerationLedgerEntry."Dimension Set ID" := PowerGenerationLine."Dimension Set ID";
        GenerationLedgerEntry.Insert();
    end;
}
