page 50049 "G/L API"
{
    APIGroup = 'gl';
    APIPublisher = 'MESL';
    APIVersion = 'v1.0';
    ApplicationArea = All;
    Caption = 'gLAPI';
    DelayedInsert = true;
    EntityName = 'gl';
    EntitySetName = 'gls';
    PageType = API;
    SourceTable = "G/L Account";
    SourceTableView = where("Account Type" = const(Posting), "Direct Posting" = const(true));

    layout
    {
        area(Content)
        {
            repeater(General)
            {
                field(SystemId; Rec.SystemId)
                {

                }
                field("no"; Rec."No.")
                {

                }
                field(name; Rec.Name)
                {

                }

            }
        }
    }
}
