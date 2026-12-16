tableextension 50425 "UserSetup Ext" extends "User Setup"
{
    fields
    {
        field(50000; "Journal Template Name"; Code[20])
        {
            DataClassification = ToBeClassified;
        }
        field(50002; "Journal Batch Name"; Code[20])
        {
            DataClassification = ToBeClassified;
        }
        field(50005; "Reactivate Employee"; Boolean)
        {
            DataClassification = ToBeClassified;
        }
        field(50001; "Create NoSeries"; Boolean)
        {
            DataClassification = ToBeClassified;
        }
        field(50003; "Approval IDs"; Code[100])
        {
            DataClassification = ToBeClassified;

            trigger OnLookup()
            begin
                UserSetup.Find('-');
                if PAGE.RunModal(PAGE::"User Setup", UserSetup) = ACTION::LookupOK then begin
                    if ("Approval IDs" = '') and ("Approver ID" = '') then
                        "Approval IDs" := UserSetup."User ID"
                    else
                        if ("Approval IDs" = '') and ("Approver ID" <> '') then
                            "Approval IDs" := "Approver ID" + '|' + UserSetup."User ID"
                        else
                            if ("Approval IDs" <> '') then
                                "Approval IDs" := "Approval IDs" + '|' + UserSetup."User ID";
                end;
            end;
        }
        field(50004; "Change Role"; Boolean)
        {
            DataClassification = ToBeClassified;
        }
    }

    var
        UserSetup: Record "User Setup";
}
