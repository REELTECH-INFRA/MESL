pageextension 50508 "GeneralLedgerEntries Ext" extends "General Ledger Entries"
{
    layout
    {
        addafter(Amount)
        {
            field("Add-Currency Amount"; Rec."Additional-Currency Amount")
            {
                ApplicationArea = All;
                Editable = false;
            }
        }
        addlast(Control1)
        {
            field(Recipient; Rec.Recipient)
            {
                Editable = false;
                ApplicationArea = All;
                Visible = true;
            }
            field("WHT Vendor"; Rec."WHT Vendor")
            {
                ApplicationArea = All;
            }
            field("WHT Vendor Name"; Rec."WHT Vendor Name")
            {
                ApplicationArea = All;
            }
            field("Vendor TIN"; Rec."Vendor TIN")
            {
                ApplicationArea = All;
            }
            field(SourceName;SourceName)
            {
                ApplicationArea = All;
            }
        }
    }
    trigger OnAfterGetRecord()
    begin
        CASE Rec."Source Type" OF
            0:
                SourceName := '';
            1:
                IF CustRec.GET(Rec."Source No.") THEN BEGIN
                    SourceName := CustRec.Name;
                END ELSE BEGIN
                    SourceName := '';
                END;

            2:
                IF VendRec.GET(Rec."Source No.") THEN BEGIN
                    SourceName := VendRec.Name;
                END ELSE BEGIN
                    SourceName := '';
                END;

            3:
                IF BankRec.GET(Rec."Source No.") THEN BEGIN
                    SourceName := BankRec.Name;
                END ELSE BEGIN
                    SourceName := '';
                END;

            4:
                IF FARec.GET(Rec."Source No.") THEN BEGIN
                    SourceName := FARec.Description;
                END ELSE BEGIN
                    SourceName := '';
                END;
        END;
    end;

    var
        SourceName: Text[100];

        CustRec: Record Customer;
        VendRec: Record Vendor;
        BankRec: Record "Bank Account";
        FARec: Record "Fixed Asset";
        OldSourceNo: Code[20];

}
