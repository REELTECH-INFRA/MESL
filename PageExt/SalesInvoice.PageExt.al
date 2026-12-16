pageextension 50518 "SalesInvoice Ext" extends "Sales Invoice"
{
    layout
    {
        addlast(General)
        {
            group("Energy Details")
            {
                Caption = 'Energy Details';
                field("Declared Capacity (MW)"; Rec."Declared Capacity (MW)")
                {
                    ApplicationArea = All;
                }
                field("Declared Capacity (MWh)"; Rec."Declared Capacity (MWh)")
                {
                    ApplicationArea = All;
                }
                field("Energy Generation (MWh)"; Rec."Energy Generation (MWh)")
                {
                    ApplicationArea = All;
                }
                field("Energy Import (MWh)"; Rec."Energy Import (MWh)")
                {
                    ApplicationArea = All;
                }
                field("Transmission Loss Factor"; Rec."Transmission Loss Factor")
                {
                    ApplicationArea = All;
                }
                field("Energy Consumption (KWh)"; Rec."Energy Consumption (KWh)")
                {
                    ApplicationArea = All;
                }
                field("Energy Consumption (MWh)"; Rec."Energy Consumption (MWh)")
                {
                    ApplicationArea = All;
                }
                field("Contracted Capacity (MW)"; Rec."Contracted Capacity (MW)")
                {
                    ApplicationArea = All;
                }
                field("Contracted Capacity (MWh)"; Rec."Contracted Capacity (MWh)")
                {
                    ApplicationArea = All;
                }
                field("Unutilised Energy (MWh)"; Rec."Unutilised Energy (MWh)")
                {
                    ApplicationArea = All;
                }

                field("Shortcut Dimension 1 Codes"; Rec."Shortcut Dimension 1 Code")
                {
                    ApplicationArea = All;
                }


                field("Shortcut Dimension 2 Codes"; Rec."Shortcut Dimension 2 Code")
                {
                    ApplicationArea = All;
                }


            }
        }

        modify("Posting Description")
        {
            ApplicationArea = Suite;
            Visible = true;
        }



    }

    actions
    {
        modify(post)
        {
            trigger OnBeforeAction()
            begin
                if CompanyName = 'Mainstream Foundation' then begin
                    Rec.Testfield(Rec."Shortcut Dimension 1 Code");
                    Rec.Testfield(Rec."Shortcut Dimension 2 Code");
                end;

            end;
        }
    }
}
