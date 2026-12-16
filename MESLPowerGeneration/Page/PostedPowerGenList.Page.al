page 50106 "Posted Power Gen. List"
{
    Caption = 'Posted Power Generation';
    PageType = List;
    SourceTable = "Posted Power Gen. Header";
    ApplicationArea = All;
    UsageCategory = History;
    CardPageId = "Posted Power Generation";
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
                    ToolTip = 'Specifies the posted document number.';
                }
                field("Generation Date"; Rec."Generation Date")
                {
                    ToolTip = 'Specifies the day the figures are for.';
                }
                field(Station; Rec.Station)
                {
                    ToolTip = 'Specifies the station.';
                }
                field("Total Generated MWh"; Rec."Total Generated MWh")
                {
                    ToolTip = 'Specifies the total generated MWh on the document.';
                }
                field("Pre-Assigned No."; Rec."Pre-Assigned No.")
                {
                    ToolTip = 'Specifies the number the document had before posting.';
                }
                field("Posted By"; Rec."Posted By")
                {
                    ToolTip = 'Specifies who posted the document.';
                }
                field("Posted At"; Rec."Posted At")
                {
                    ToolTip = 'Specifies when the document was posted.';
                }
            }
        }
    }

    actions
    {
        area(Navigation)
        {
            action(LedgerEntries)
            {
                Caption = 'Ledger Entries';
                Image = LedgerEntries;
                RunObject = page "Generation Ledger Entries";
                RunPageLink = "Document No." = field("No.");
                RunPageView = sorting("Document No.", "Posting Date");
                ToolTip = 'View the ledger entries posted from this document.';
            }
        }
        area(Promoted)
        {
            actionref(LedgerEntries_Promoted; LedgerEntries) { }
        }
    }
}
