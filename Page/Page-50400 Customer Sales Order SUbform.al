// pageextension 50400 "Custom Sales Order Subform" extends "Sales Order Subform"
// {
//     layout
//     {
//         // Hide standard Sales Line fields
//         // modify()
//         // {
//         //     Visible = false;
//         // }
//         modify(Type)
//         {
//             Visible = false;
//         }
//         modify("No.")
//         {
//             Visible = false;
//         }
//         modify(Description)
//         {
//             Visible = false;
//         }
//         modify("Location Code")
//         {
//             Visible = false;
//         }
//         // modify(Reserve)
//         // {
//         //     Visible = false;
//         // }
//         // Add more modify statements to hide other standard line fields

//         // Add custom prescription line fields
//         addfirst(Content)
//         {
//             field("Medicine Code"; Rec."Medicine Code")
//             {
//                 ApplicationArea = All;
//                 ToolTip = 'Specifies the medicine code.';
//                 ShowMandatory = true;
//             }
//             field("Medicine Name"; Rec."Medicine Name")
//             {
//                 ApplicationArea = All;
//                 ToolTip = 'Specifies the medicine name.';
//                 Editable = false;
//             }
//             field("Generic Name"; Rec."Generic Name")
//             {
//                 ApplicationArea = All;
//                 ToolTip = 'Specifies the generic name.';
//                 Editable = false;
//             }
//             field(Strength; Rec.Strength)
//             {
//                 ApplicationArea = All;
//                 ToolTip = 'Specifies the strength.';
//                 Editable = false;
//             }
//             field("Dosage Form"; Rec."Dosage Form")
//             {
//                 ApplicationArea = All;
//                 ToolTip = 'Specifies the dosage form.';
//                 Editable = false;
//             }
//         }

//         addafter("Dosage Form")
//         {
//             field(Quantity1; Rec.Quantity)
//             {
//                 ApplicationArea = All;
//                 ToolTip = 'Specifies the quantity.';
//                 ShowMandatory = true;
//             }
//             field("Unit of Measure1"; Rec."Unit of Measure")
//             {
//                 ApplicationArea = All;
//                 ToolTip = 'Specifies the unit of measure.';
//                 Editable = false;
//             }
//             field("Dosage Instructions"; Rec."Dosage Instructions")
//             {
//                 ApplicationArea = All;
//                 ToolTip = 'Specifies dosage instructions.';
//             }
//             field(Duration; Rec.Duration)
//             {
//                 ApplicationArea = All;
//                 ToolTip = 'Specifies the duration in days.';
//             }
//             field("Start Date"; Rec."Start Date")
//             {
//                 ApplicationArea = All;
//                 ToolTip = 'Specifies the start date.';
//             }
//             field("End Date"; Rec."End Date")
//             {
//                 ApplicationArea = All;
//                 ToolTip = 'Specifies the end date.';
//                 Editable = false;
//             }
//         }

//         addafter("End Date")
//         {
//             field("Refills Allowed"; Rec."Refills Allowed")
//             {
//                 ApplicationArea = All;
//                 ToolTip = 'Specifies the number of refills allowed.';
//             }
//             field("Standard Price"; Rec."Standard Price")
//             {
//                 ApplicationArea = All;
//                 ToolTip = 'Specifies the standard price.';
//                 Editable = false;
//             }
//             field(Amount; Rec.Amount)
//             {
//                 ApplicationArea = All;
//                 ToolTip = 'Specifies the line amount.';
//                 Editable = false;
//             }
//             // field("Line Status"; Rec.Status)
//             // {
//             //     ApplicationArea = All;
//             //     ToolTip = 'Specifies the line status.';
//             //     Editable = false;
//             //     Style = Strong;
//             //     StyleExpr = StatusStyleExpr;
//             // }
//             field("Dispensed Quantity"; Rec."Dispensed Quantity")
//             {
//                 ApplicationArea = All;
//                 ToolTip = 'Specifies the dispensed quantity.';
//                 Editable = false;
//             }
//             field("Remaining Quantity"; Rec."Remaining Quantity")
//             {
//                 ApplicationArea = All;
//                 ToolTip = 'Specifies the remaining quantity.';
//                 Editable = false;
//             }
//         }
//     }

//     trigger OnAfterGetRecord()
//     begin
//         // Set style expression for status
//         // StatusStyleExpr := Rec.Status = Rec.Status::Released;
//     end;

//     var
//         StatusStyleExpr: Boolean;
// }