tableextension 50429 PurchLineExt extends "Purchase Line"
{
    fields
    {
        field(50000; "Header Id"; Guid)
        {
            Caption = 'Header Id';
            TableRelation = "Purchase Header".SystemId;
        }
    }
    var
        ImprestHeader: Record "Purchase Header";
    // PurchHead: Record "Purchase Header";

    trigger OnInsert()
    begin
        if ImprestHeader.Get(Rec."Document Type", Rec."Document No.") then begin
            Rec."Header Id" := ImprestHeader.SystemId;
            Rec."Shortcut Dimension 1 Code" := ImprestHeader."Shortcut Dimension 1 Code";
            Rec."Shortcut Dimension 2 Code" := ImprestHeader."Shortcut Dimension 2 Code";
            Rec.VALIDATE("Buy-from Vendor No.", ImprestHeader."Buy-from Vendor No.");
        end;
    end;


}
