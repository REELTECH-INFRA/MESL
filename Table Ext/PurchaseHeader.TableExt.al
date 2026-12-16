tableextension 50415 "PurchaseHeader Ext" extends "Purchase Header"
{
    fields
    {
        // modify("Shortcut Dimension 1 Code")
        // {
        //     trigger onbeforeValidate()
        //     begin
        //         if (companyName = 'Mainstream Foundation') then begin

        //             if "Shortcut Dimension 1 Code" = '' then
        //                 error('Shortcut Dimension 1 Code must not be blank');
        //         end;

        //     end;

        // }
        // modify("Shortcut Dimension 2 Code")
        // {
        //     trigger onbeforeValidate()
        //     begin
        //         if (companyName = 'Mainstream Foundation') then begin

        //             if "Shortcut Dimension 2 Code" = '' then
        //                 error('Shortcut Dimension 2 Code must not be blank');
        //         end;

        //     end;
        // }
        field(50025; "SRA No"; Code[30])
        {
            DataClassification = ToBeClassified;
        }
        field(50026; "Batch Post"; Boolean)
        {
            DataClassification = ToBeClassified;
        }
    }
}
