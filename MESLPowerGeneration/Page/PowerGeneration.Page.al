page 50104 "Power Generation"
{
    Caption = 'Power Generation';
    PageType = Document;
    SourceTable = "Power Generation Header";
    RefreshOnActivate = true;

    layout
    {
        area(Content)
        {
            group(General)
            {
                Caption = 'General';
                Editable = IsOpen;

                field("No."; Rec."No.")
                {
                    ApplicationArea = All;
                    Importance = Promoted;
                    ToolTip = 'Specifies the document number.';
                }
                field("Generation Date"; Rec."Generation Date")
                {
                    ApplicationArea = All;
                    Importance = Promoted;
                    ToolTip = 'Specifies the day the figures are for. Only one document per station per day is allowed.';
                }
                field(Station; Rec.Station)
                {
                    ApplicationArea = All;
                    Importance = Promoted;

                    ToolTip = 'Specifies the station. Get Turbines adds a line for each in-service turbine of this station.';
                    trigger OnValidate()
                    begin
                        if Rec.Station = '' then
                            exit;
                        CurrPage.SaveRecord();   // saves the header, so the lines read the new station
                        Rec.GetTurbines();
                        CurrPage.Update(false);
                    end;
                }
                field(Status; Rec.Status)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies whether the document is open or released. Released documents cannot be changed.';
                }
                field("Total Generated MWh"; Rec."Total Generated MWh")
                {
                    ApplicationArea = All;
                    Importance = Promoted;
                    ToolTip = 'Specifies the total generated MWh on the lines.';
                }
                field("Created By"; Rec."Created By")
                {
                    ApplicationArea = All;
                    Importance = Additional;
                    ToolTip = 'Specifies who created the document.';
                }
                field("Created At"; Rec."Created At")
                {
                    ApplicationArea = All;
                    Importance = Additional;
                    ToolTip = 'Specifies when the document was created.';
                }
            }
            part(Lines; "Power Generation Subform")
            {
                ApplicationArea = All;
                Caption = 'Lines';
                SubPageLink = "Document No." = field("No.");
                Editable = IsOpen;
                UpdatePropagation = Both;
            }
        }
    }

    actions
    {
        area(Processing)
        {
            // action(GetTurbines)
            // {
            //     ApplicationArea = All;
            //     Caption = 'Get Turbines';
            //     Image = GetLines;
            //     Enabled = IsOpen;
            //     ToolTip = 'Add a line for each in-service turbine of the station.';

            //     trigger OnAction()
            //     begin
            //         CurrPage.SaveRecord();
            //         Rec.GetTurbines();
            //         CurrPage.Update(false);
            //     end;
            // }
            action(Release)
            {
                ApplicationArea = All;
                Caption = 'Release';
                Image = ReleaseDoc;
                ShortcutKey = 'Ctrl+F9';
                Enabled = IsOpen;
                ToolTip = 'Check the lines and lock the document for posting.';

                trigger OnAction()
                var
                    PowerGenRelease: Codeunit "Power Gen.-Release";
                begin
                    CurrPage.SaveRecord();
                    PowerGenRelease.Release(Rec);
                    CurrPage.Update(false);
                end;
            }
            action(Reopen)
            {
                ApplicationArea = All;
                Caption = 'Reopen';
                Image = ReOpen;
                Enabled = not IsOpen;
                ToolTip = 'Reopen the document so the lines can be changed.';

                trigger OnAction()
                var
                    PowerGenRelease: Codeunit "Power Gen.-Release";
                begin
                    PowerGenRelease.Reopen(Rec);
                    CurrPage.Update(false);
                end;
            }
            action(Post)
            {
                ApplicationArea = All;
                Caption = 'Post';
                Image = PostOrder;
                ShortcutKey = 'F9';
                ToolTip = 'Post the document to the generation ledger. An open document is released first.';

                trigger OnAction()
                var
                    PowerGenPost: Codeunit "Power Gen.-Post";
                begin
                    CurrPage.SaveRecord();
                    if not Confirm(PostQst, true, Rec."No.") then
                        exit;
                    PowerGenPost.Run(Rec);
                    Message(PostedMsg, PowerGenPost.GetPostedDocumentNo());
                    CurrPage.Close();
                end;
            }
        }
        area(Promoted)
        {
            group(Category_Process)
            {
                Caption = 'Process';

                //   actionref(GetTurbines_Promoted; GetTurbines) { }
                actionref(Release_Promoted; Release) { }
                actionref(Reopen_Promoted; Reopen) { }
                actionref(Post_Promoted; Post) { }
            }
        }
    }

    trigger OnAfterGetCurrRecord()
    begin
        IsOpen := Rec.Status = Rec.Status::Open;
    end;

    trigger OnNewRecord(BelowxRec: Boolean)
    begin
        IsOpen := true;
    end;

    var
        IsOpen: Boolean;
        PostQst: Label 'Do you want to post document %1?', Comment = '%1 = Document No.';
        PostedMsg: Label 'The document was posted as %1.', Comment = '%1 = Posted Document No.';
}
