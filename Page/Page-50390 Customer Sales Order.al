// pageextension 50390 "Custom Sales Order" extends "Sales Order"
// {
//     layout
//     {
//         // Hide standard Sales Header fields and show only custom prescription fields
//         modify("Sell-to Customer No.")
//         {
//             Visible = false;
//         }
//         modify("Sell-to Customer Name")
//         {
//             Visible = false;
//         }
//         modify("Sell-to Address")
//         {
//             Visible = false;
//         }
//         modify("Document Date")
//         {
//             Visible = false;
//         }
//         modify("Posting Date")
//         {
//             Visible = false;
//         }
//         // Add more modify statements to hide other standard fields as needed

//         // Add custom prescription fields to header
//         addafter("No.")
//         {
//             field("Patient No."; Rec."Patient No.")
//             {
//                 ApplicationArea = All;
//                 ToolTip = 'Specifies the patient number.';
//                 ShowMandatory = true;

//                 trigger OnValidate()
//                 begin
//                     CurrPage.Update(true);
//                 end;
//             }
//             field("Patient Name"; Rec."Patient Name")
//             {
//                 ApplicationArea = All;
//                 ToolTip = 'Specifies the name of the patient.';
//             }
//         }

//         addafter("Sell-to Customer Name")
//         {
//             field("Physician No."; Rec."Physician No.")
//             {
//                 ApplicationArea = All;
//                 ToolTip = 'Specifies the physician number.';
//                 ShowMandatory = true;

//                 trigger OnValidate()
//                 begin
//                     CurrPage.Update(true);
//                 end;
//             }
//             field("Physician Name"; Rec."Physician Name")
//             {
//                 ApplicationArea = All;
//                 ToolTip = 'Specifies the name of the physician.';
//             }
//             field("Prescription Date"; Rec."Prescription Date")
//             {
//                 ApplicationArea = All;
//                 ToolTip = 'Specifies the date when the prescription was created.';
//             }
//             field("Prescription Status"; Rec.Status)
//             {
//                 ApplicationArea = All;
//                 ToolTip = 'Specifies the status of the prescription.';
//             }
//             field("Total Amount"; Rec."Total Amount")
//             {
//                 ApplicationArea = All;
//                 ToolTip = 'Specifies the total amount of the prescription.';
//                 Editable = false;
//             }
//         }

//         addafter("Posting Date")
//         {
//             group("Prescription Details")
//             {
//                 Caption = 'Prescription Details';
//                 field("Created Date"; Rec."SystemCreatedAt")
//                 {
//                     ApplicationArea = All;
//                     ToolTip = 'Specifies when the prescription was created.';
//                     Editable = false;
//                 }
//                 field("Created By"; Rec."SystemCreatedBy")
//                 {
//                     ApplicationArea = All;
//                     ToolTip = 'Specifies who created the prescription.';
//                     Editable = false;
//                 }
//                 field("Last Modified Date"; Rec."SystemModifiedAt")
//                 {
//                     ApplicationArea = All;
//                     ToolTip = 'Specifies when the prescription was last modified.';
//                     Editable = false;
//                 }
//             }
//         }
//     }

//     // Customize the Sales Lines part
//     actions
//     {
//         // Modify existing actions if needed
//     }

//     var
//         StatusStyleExpr: Boolean;
// }
