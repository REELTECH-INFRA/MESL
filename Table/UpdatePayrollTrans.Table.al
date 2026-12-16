table 50000 "Update Payroll Trans"
{

    fields
    {
        field(1; "No."; Code[20])
        {

            trigger OnValidate()
            begin
                // if "No." <> xRec."No." then begin
                //     HRSetup.GET;
                //     NoSeriesMgt.TestManual(HRSetup."Transaction Update Nos.");
                //     "No." := '';
                // end;
            end;
        }
        field(2; "All Employees"; Boolean)
        {
        }
        field(3; "Job ID"; Code[30])
        {

            // TableRelation = "Table60001.Field1";

            trigger OnValidate()
            begin
                // if HRJobs.GET("Job ID") then
                //     "Job Decription" := HRJobs."Job Description"
            end;
        }
        field(4; "Job Decription"; Text[50])
        {
            Editable = false;
        }
        field(5; Approved; Boolean)
        {
        }
        field(6; "Transaction ID"; Code[20])
        {
            TableRelation = "prTransaction Codes"."Transaction Code";

            trigger OnValidate()
            begin
                if prTransCode.Get("Transaction ID") then
                    "Transaction Name" := prTransCode."Transaction Name";
            end;
        }
        field(7; "Transaction Name"; Text[30])
        {
        }
        field(8; "Employees Updated"; Boolean)
        {
        }
    }

    keys
    {
        key(Key1; "No.")
        {
            Clustered = true;
        }
    }

    fieldgroups
    {
    }

    trigger OnInsert()
    begin
        // if "No." = '' then begin
        //     HRSetup.RESET;
        //     HRSetup.GET;
        //     HRSetup.TESTFIELD(HRSetup."Transaction Update Nos.");
        //     NoSeriesMgt.InitSeries(HRSetup."Transaction Update Nos.", xRec."No.", 0D, "No.", "No.");
        // end;
    end;

    var
        prTransCode: Record "prTransaction Codes";
        NoSeriesMgt: Codeunit "No. Series";
}

