codeunit 50102 "Power Gen. Install"
{
    Subtype = Install;

    trigger OnInstallAppPerCompany()
    var
        PGSetup: Record "Power Generation Setup";
        Dimension: Record Dimension;
    begin
        PGSetup.GetSetup();

        if PGSetup."Generation Nos." = '' then begin
            CreateNoSeries(GenerationNosTok, GenerationNosDescTxt, 'PGEN-00001');
            PGSetup."Generation Nos." := GenerationNosTok;
        end;
        if PGSetup."Posted Generation Nos." = '' then begin
            CreateNoSeries(PostedGenerationNosTok, PostedGenerationNosDescTxt, 'PPGEN-00001');
            PGSetup."Posted Generation Nos." := PostedGenerationNosTok;
        end;
        if (PGSetup."Turbine Dimension Code" = '') and Dimension.Get(TurbineDimTok) then
            PGSetup."Turbine Dimension Code" := TurbineDimTok;

        PGSetup.Modify();
    end;

    var
        GenerationNosTok: Label 'PGEN', Locked = true;
        PostedGenerationNosTok: Label 'PPGEN', Locked = true;
        TurbineDimTok: Label 'TURBINE', Locked = true;
        GenerationNosDescTxt: Label 'Power Generation';
        PostedGenerationNosDescTxt: Label 'Posted Power Generation';

    local procedure CreateNoSeries(SeriesCode: Code[20]; Description: Text[100]; StartingNo: Code[20])
    var
        NoSeries: Record "No. Series";
        NoSeriesLine: Record "No. Series Line";
    begin
        if NoSeries.Get(SeriesCode) then
            exit;

        NoSeries.Init();
        NoSeries.Code := SeriesCode;
        NoSeries.Description := Description;
        NoSeries."Default Nos." := true;
        NoSeries."Manual Nos." := false;
        NoSeries.Insert();

        NoSeriesLine.Init();
        NoSeriesLine."Series Code" := SeriesCode;
        NoSeriesLine."Line No." := 10000;
        NoSeriesLine."Starting No." := StartingNo;
        NoSeriesLine."Increment-by No." := 1;
        NoSeriesLine.Insert();
    end;
}
