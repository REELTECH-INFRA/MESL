page 50107 "Posted Power Generation"
{
    Caption = 'Posted Power Generation';
    PageType = Document;
    SourceTable = "Posted Power Gen. Header";
    Editable = false;
    InsertAllowed = false;
    DeleteAllowed = false;

    layout
    {
        area(Content)
        {
            group(General)
            {
                Caption = 'General';

                field("No."; Rec."No.")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the posted document number.';
                }
                field("Generation Date"; Rec."Generation Date")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the day the figures are for.';
                }
                field(Station; Rec.Station)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the station.';
                }
                field("Total Generated MWh"; Rec."Total Generated MWh")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the total generated MWh on the document.';
                }
                field("Pre-Assigned No."; Rec."Pre-Assigned No.")
                {
                    ApplicationArea = All;
                    Importance = Additional;
                    ToolTip = 'Specifies the number the document had before posting.';
                }
                field("Posted By"; Rec."Posted By")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies who posted the document.';
                }
                field("Posted At"; Rec."Posted At")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies when the document was posted.';
                }
            }
            part(Lines; "Posted Power Gen. Subform")
            {
                ApplicationArea = All;
                Caption = 'Lines';
                SubPageLink = "Document No." = field("No.");
            }
        }
    }

    actions
    {
        area(Navigation)
        {
            action(LedgerEntries)
            {
                ApplicationArea = All;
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
