codeunit 50100 "Power Gen.-Release"
{
    TableNo = "Power Generation Header";

    trigger OnRun()
    begin
        Release(Rec);
    end;

    var
        NoLinesErr: Label 'There is nothing to release. Document %1 has no lines.', Comment = '%1 = Document No.';

    procedure Release(var PowerGenerationHeader: Record "Power Generation Header")
    var
        PowerGenerationLine: Record "Power Generation Line";
    begin
        if PowerGenerationHeader.Status = PowerGenerationHeader.Status::Released then
            exit;

        PowerGenerationHeader.TestField("Generation Date");
        PowerGenerationHeader.TestField(Station);
        PowerGenerationHeader.CheckGenerationDate();
        PowerGenerationHeader.CheckDuplicate();

        PowerGenerationLine.SetRange("Document No.", PowerGenerationHeader."No.");
        if not PowerGenerationLine.FindSet() then
            Error(NoLinesErr, PowerGenerationHeader."No.");
        repeat
            CheckLine(PowerGenerationLine);
        until PowerGenerationLine.Next() = 0;

        PowerGenerationHeader.Status := PowerGenerationHeader.Status::Released;
        PowerGenerationHeader.Modify(false);
    end;

    procedure Reopen(var PowerGenerationHeader: Record "Power Generation Header")
    begin
        if PowerGenerationHeader.Status = PowerGenerationHeader.Status::Open then
            exit;
        PowerGenerationHeader.Status := PowerGenerationHeader.Status::Open;
        PowerGenerationHeader.Modify(false);
    end;

    local procedure CheckLine(var PowerGenerationLine: Record "Power Generation Line")
    begin
        PowerGenerationLine.TestField("Turbine Code");
        PowerGenerationLine.CheckTurbine();
        PowerGenerationLine.CheckCapacity();
        PowerGenerationLine.TestField("Dimension Set ID");
    end;
}
