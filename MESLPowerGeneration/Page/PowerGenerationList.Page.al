page 50103 "Power Generation List"
{
    Caption = 'Power Generation';
    PageType = List;
    SourceTable = "Power Generation Header";
    ApplicationArea = All;
    UsageCategory = Lists;
    CardPageId = "Power Generation";
    Editable = false;
    SourceTableView = sorting("Generation Date", Station) order(descending);

    layout
    {
        area(Content)
        {
            repeater(Documents)
            {
                field("No."; Rec."No.")
                {
                    ToolTip = 'Specifies the document number.';
                }
                field("Generation Date"; Rec."Generation Date")
                {
                    ToolTip = 'Specifies the day the figures are for.';
                }
                field(Station; Rec.Station)
                {
                    ToolTip = 'Specifies the station.';
                }
                field(Status; Rec.Status)
                {
                    ToolTip = 'Specifies whether the document is open or released.';
                }
                field("No. of Lines"; Rec."No. of Lines")
                {
                    ToolTip = 'Specifies the number of turbine lines.';
                }
                field("Total Generated MWh"; Rec."Total Generated MWh")
                {
                    ToolTip = 'Specifies the total generated MWh on the document.';
                }
                field("Created By"; Rec."Created By")
                {
                    ToolTip = 'Specifies who created the document.';
                }
            }
        }
    }

    actions
    {
        area(Processing)
        {
            action(Post)
            {
                Caption = 'Post';
                Image = PostOrder;
                ShortcutKey = 'F9';
                ToolTip = 'Post the selected document to the generation ledger.';

                trigger OnAction()
                var
                    PowerGenPost: Codeunit "Power Gen.-Post";
                begin
                    if not Confirm(PostQst, true, Rec."No.") then
                        exit;
                    PowerGenPost.Run(Rec);
                    Message(PostedMsg, PowerGenPost.GetPostedDocumentNo());
                    CurrPage.Update(false);
                end;
            }
        }
        area(Navigation)
        {
            action(PostedDocuments)
            {
                Caption = 'Posted Documents';
                Image = PostedOrder;
                RunObject = page "Posted Power Gen. List";
                ToolTip = 'View posted power generation documents.';
            }
            action(LedgerEntries)
            {
                Caption = 'Ledger Entries';
                Image = LedgerEntries;
                RunObject = page "Generation Ledger Entries";
                ToolTip = 'View posted generation ledger entries.';
            }
        }
        area(Reporting)
        {
            action(MonthlyReport)
            {
                Caption = 'Monthly Power Generation';
                Image = Report;
                RunObject = report "Monthly Power Generation";
                ToolTip = 'Show posted generated MWh by turbine and month.';
            }
            action(TurbineEfficiencyReport)
            {
                Caption = 'Turbine Efficiency';
                Image = Report;
                RunObject = report "Turbine Efficiency";
                ToolTip = 'Show monthly MWh, year-to-date capacity and year-to-date load factor by turbine.';
            }
        }
        area(Promoted)
        {
            actionref(Post_Promoted; Post) { }
            actionref(MonthlyReport_Promoted; MonthlyReport) { }
            actionref(TurbineEfficiency_Promoted; TurbineEfficiencyReport) { }
        }
    }

    var
        PostQst: Label 'Do you want to post document %1?', Comment = '%1 = Document No.';
        PostedMsg: Label 'The document was posted as %1.', Comment = '%1 = Posted Document No.';
}
