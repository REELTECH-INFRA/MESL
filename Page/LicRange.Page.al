// page 50031 LicRange
// {
//     PageType = List;
//     SourceTable = "Permission Range";

//     layout
//     {
//         area(content)
//         {
//             repeater(Group)
//             {
//                 field("Object Type"; Rec."Object Type")
//                 {
//                 }
//                 field("Index"; Rec.Index)
//                 {
//                 }
//                 field("From"; Rec.From)
//                 {
//                 }
//                 field("To"; Rec."To")
//                 {
//                 }
//             }
//         }
//     }

//     actions
//     {
//     }
// }




using System.Security.AccessControl;

page 50031 LicRange
{
    PageType = List;
    SourceTable = "License Permission";
    ApplicationArea = All;
    UsageCategory = Administration;
    Caption = 'License Permissions';
    Editable = false;
    InsertAllowed = false;
    ModifyAllowed = false;
    DeleteAllowed = false;

    layout
    {
        area(Content)
        {
            repeater(General)
            {
                field("Object Type"; Rec."Object Type")
                {
                    ApplicationArea = All;
                }
                field("Object Number"; Rec."Object Number")
                {
                    ApplicationArea = All;
                }
                field("Read Permission"; Rec."Read Permission")
                {
                    ApplicationArea = All;
                }
                field("Insert Permission"; Rec."Insert Permission")
                {
                    ApplicationArea = All;
                }
                field("Modify Permission"; Rec."Modify Permission")
                {
                    ApplicationArea = All;
                }
                field("Delete Permission"; Rec."Delete Permission")
                {
                    ApplicationArea = All;
                }
                field("Execute Permission"; Rec."Execute Permission")
                {
                    ApplicationArea = All;
                }
                field("Limited Usage Permission"; Rec."Limited Usage Permission")
                {
                    ApplicationArea = All;
                }
            }
        }
    }
}