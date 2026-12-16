page 50009 "prList TransCode"
{
    CardPageID = "prTransaction Code";
    PageType = List;
    SourceTable = "prTransaction Codes";
    SourceTableView = WHERE ("Non-Transactional" = CONST (false));
    ApplicationArea = All;

    layout
    {
        area(content)
        {
            repeater(Control1102755000)
            {
                Enabled = true;
                ShowCaption = false;
                field("Transaction Code"; Rec."Transaction Code")
                {
                    Editable = false;
                }
                field("Transaction Name"; Rec."Transaction Name")
                {
                    Editable = false;
                }
                field("Transaction Type"; Rec."Transaction Type")
                {
                    Editable = false;
                    Enabled = true;
                }
                field(Frequency; Rec.Frequency)
                {
                    Editable = true;
                    Enabled = true;
                }
                field("Transaction Category"; Rec."Transaction Category")
                {
                    Visible = false;
                }
                field(Taxable; Rec.Taxable)
                {
                    Editable = true;
                    Enabled = true;
                }
                field("Balance Type"; Rec."Balance Type")
                {
                    Editable = false;
                    Enabled = true;
                }
                field("Transfer to"; Rec."Transfer to")
                {
                }
                field("Gross Variation"; Rec."Gross Variation")
                {
                    Visible = false;
                }
                field("IsCoop/LnRep"; Rec."IsCoop/LnRep")
                {
                }
                field("coop parameters"; Rec."coop parameters")
                {
                }
                field("Is Cash"; Rec."Is Cash")
                {
                    Editable = false;
                    Enabled = true;
                }
                field("Is Formula"; Rec."Is Formula")
                {
                    Editable = false;
                    Enabled = true;
                }
                field(Subledger; Rec.Subledger)
                {
                }
                field(Formula; Rec.Formula)
                {
                    Editable = false;
                    Enabled = true;
                }
                field("Amount Preference"; Rec."Amount Preference")
                {
                    Editable = false;
                    Enabled = true;
                }
                field("Special Transactions"; Rec."Special Transactions")
                {
                    Editable = false;
                    Enabled = true;
                }
                field("Deduct Premium"; Rec."Deduct Premium")
                {
                    Editable = false;
                    Enabled = true;
                }
                field("Nominal Interest Rate"; Rec."Nominal Interest Rate")
                {
                    Editable = false;
                    Enabled = true;
                }
                field("GL Account"; Rec."GL Account")
                {
                }
                field("Repayment Method"; Rec."Repayment Method")
                {
                    Editable = false;
                    Enabled = true;
                }
                field("Fringe Benefit"; Rec."Fringe Benefit")
                {
                    Editable = false;
                    Enabled = true;
                }
                field("Voluntary Contribution"; Rec."Voluntary Contribution")
                {
                }
            }
        }
    }

    actions
    {
        area(navigation)
        {
            group(View)
            {
                Caption = 'View';
                action("SetUp Card")
                {
                    Caption = 'SetUp Card';
                    // RunObject = Page Page39005519;
                    // RunPageLink = Field1 = FIELD ("Transaction Code");
                    // RunPageView = SORTING (Field1);
                }
            }
        }
    }
}

