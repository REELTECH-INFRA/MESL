pageextension 50521 "UserSetup Ext" extends "User Setup"
{
    layout
    {
        addlast(Control1)
        {
            field("Approval IDs"; Rec."Approval IDs")
            {
                ApplicationArea = All;
            }
            field("Journal Template Name"; Rec."Journal Template Name")
            {
                ApplicationArea = All;
            }
            field("Journal Batch Name"; Rec."Journal Batch Name")
            {
                ApplicationArea = All;
            }
            field("Create NoSeries"; Rec."Create NoSeries")
            {
                ApplicationArea = All;
            }
            field("Change Role"; Rec."Change Role")
            {
                ApplicationArea = All;
            }
        }
    }
}
