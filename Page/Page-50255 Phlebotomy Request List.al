page 50255 "Phlebotomy Request List"
{
    PageType = List;
    ApplicationArea = All;
    UsageCategory = Lists;
    SourceTable = "Phlebotomy Request";
    Caption = 'Phlebotomy Requests';
    CardPageId = "Phlebotomy Request Card";
    Editable = false;

    layout
    {
        area(Content)
        {
            repeater(General)
            {
                field("Request No."; Rec."Request No.")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the laboratory number for tracking.';
                }
                field("Lab No."; Rec."Lab No.")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the laboratory number for tracking.';
                }
                field("Patient Name"; Rec."Patient Name")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the name of the patient.';
                }
                field("Patient Type"; Rec."Patient Type")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the type of patient (Inpatient/Outpatient/Emergency).';
                }
                field(Age; Rec.Age)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the age of the patient.';
                }
                field(Gender; Rec.Gender)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the gender of the patient.';
                }
                field("Order Date"; Rec."Order Date")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the date when the phlebotomy was ordered.';
                }
                field("Order Time"; Rec."Order Time")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the time when the phlebotomy was ordered.';
                }
                field("Order From"; Rec."Order From")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the department or ward where the order originated.';
                }
                field("Requested By"; Rec."Requested By")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the healthcare professional who requested the phlebotomy.';
                }
                field("Collection Location"; Rec."Collection Location")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies where the blood collection should take place.';
                }
                field("Scheduled Date"; Rec."Scheduled Date")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the scheduled date for blood collection.';
                }
                field("Scheduled Time"; Rec."Scheduled Time")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the scheduled time for blood collection.';
                }
                field("Tests Requested"; Rec."Tests Requested")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the list of tests requiring blood collection.';
                }
                field("Tube Types"; Rec."Tube Types")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the types of blood collection tubes required.';
                }
                field("Volume Required"; Rec."Volume Required")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the total blood volume required for all tests.';
                }
                field(Status; Rec.Status)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the current status of the phlebotomy request.';
                    StyleExpr = StatusStyle;
                }
                field("Assigned Phlebotomist"; Rec."Assigned Phlebotomist")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the phlebotomist assigned to this request.';
                }
                field("Collection Date"; Rec."Collection Date")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the actual date when blood was collected.';
                }
                field("Collection Time"; Rec."Collection Time")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the actual time when blood was collected.';
                }
                field("Collected By"; Rec."Collected By")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies who collected the blood specimen.';
                }
            }
        }
        area(FactBoxes)
        {

        }
    }

    actions
    {
        area(Processing)
        {
            action("New Phlebotomy Request")
            {
                ApplicationArea = All;
                Caption = 'New Phlebotomy Request';
                Image = New;
                Promoted = true;
                PromotedCategory = New;
                PromotedIsBig = true;
                ToolTip = 'Create a new phlebotomy request.';

                trigger OnAction()
                var
                    PhlebotomyRequest: Record "Phlebotomy Request";
                    PhlebotomyCard: Page "Phlebotomy Request Card";
                begin
                    PhlebotomyRequest.Init();
                    PhlebotomyCard.SetTableView(PhlebotomyRequest);
                    PhlebotomyCard.RunModal();
                end;
            }

            action("Assign Phlebotomist")
            {
                ApplicationArea = All;
                Caption = 'Assign Phlebotomist';
                Image = User;
                Promoted = true;
                PromotedCategory = Process;
                ToolTip = 'Assign a phlebotomist to this collection request.';
                // Enabled = Rec.Status = Rec.Status::"Pending";

                trigger OnAction()
                var
                    Phlebotomist: Code[50];
                begin

                end;
            }

            action("Mark In Progress")
            {
                ApplicationArea = All;
                Caption = 'Mark In Progress';
                Image = Start;
                Promoted = true;
                PromotedCategory = Process;
                ToolTip = 'Mark the phlebotomy request as in progress.';
                // Enabled = Rec.Status = Rec.Status::Scheduled;

                trigger OnAction()
                begin
                    if Confirm('Mark phlebotomy request %1 as in progress?', true, Rec."Lab No.") then begin
                        Rec.Status := Rec.Status::"In Progress";
                        Rec."Collection Start Time" := Time();
                        Rec.Modify(true);
                        Message('Request %1 marked as in progress.', Rec."Lab No.");
                    end;
                end;
            }

            action("Mark Collected")
            {
                ApplicationArea = All;
                Caption = 'Mark as Collected';
                Image = Completed;
                Promoted = true;
                PromotedCategory = Process;
                ToolTip = 'Mark the specimen as successfully collected.';
                // Enabled = Rec.Status = Rec.Status::"In Progress";

                trigger OnAction()
                begin
                    if Confirm('Mark specimen collection as completed for request %1?', true, Rec."Lab No.") then begin
                        Rec.Status := Rec.Status::Collected;
                        Rec."Collection Date" := Today();
                        Rec."Collection Time" := Time();
                        Rec."Collected By" := Rec."Assigned Phlebotomist";
                        Rec.Modify(true);
                        Message('Specimen for request %1 marked as collected.', Rec."Lab No.");
                    end;
                end;
            }

            action("Mark Failed")
            {
                ApplicationArea = All;
                Caption = 'Mark Failed';
                Image = Cancel;
                Promoted = true;
                PromotedCategory = Process;
                ToolTip = 'Mark the phlebotomy attempt as failed.';
                // Enabled = Rec.Status in [Rec.Status::"In Progress", Rec.Status::Scheduled];

                trigger OnAction()
                begin

                end;
            }

            action("Print Collection Label")
            {
                ApplicationArea = All;
                Caption = 'Print Collection Label';
                Image = Print;
                Promoted = true;
                PromotedCategory = Report;
                ToolTip = 'Print specimen collection labels.';

                trigger OnAction()
                var
                    PhlebotomyRequest: Record "Phlebotomy Request";
                begin
                    PhlebotomyRequest.Copy(Rec);
                    // Report.Run(Report::"Phlebotomy Collection Label", true, false, PhlebotomyRequest);
                end;
            }

            action("Print Requisition")
            {
                ApplicationArea = All;
                Caption = 'Print Requisition';
                Image = Print;
                Promoted = true;
                PromotedCategory = Report;
                ToolTip = 'Print phlebotomy requisition form.';

                trigger OnAction()
                var
                    PhlebotomyRequest: Record "Phlebotomy Request";
                begin
                    PhlebotomyRequest.Copy(Rec);
                    // Report.Run(Report::"Phlebotomy Requisition", true, false, PhlebotomyRequest);
                end;
            }
        }

        area(Navigation)
        {
            action("Patient Chart")
            {
                ApplicationArea = All;
                Caption = 'Patient Chart';
                Image = Customer;
                Promoted = true;
                PromotedCategory = Process;
                ToolTip = 'Open patient medical record.';

                trigger OnAction()
                var
                    Patient: Record Patient;
                begin
                    if Patient.Get(Rec."Patient No.") then
                        Page.Run(Page::"Patient Card", Patient)
                    else
                        Error('Patient record not found.');
                end;
            }

            action("Test Details")
            {
                ApplicationArea = All;
                Caption = 'Test Details';
                Image = Test;
                Promoted = true;
                PromotedCategory = Process;
                ToolTip = 'View detailed test information.';

                trigger OnAction()
                var
                // LabTestCatalog: Page "Lab Test Catalog";
                begin
                    // LabTestCatalog.Run();
                end;
            }

            action("Pending Requests")
            {
                ApplicationArea = All;
                Caption = 'Pending Requests';
                Image = Filter;
                Promoted = true;
                PromotedCategory = Process;
                ToolTip = 'Show only pending phlebotomy requests.';

                trigger OnAction()
                begin
                    Rec.SetRange(Status, Rec.Status::"Pending");
                    CurrPage.Update(false);
                end;
            }

            action("Scheduled Today")
            {
                ApplicationArea = All;
                Caption = 'Scheduled Today';
                Image = Calendar;
                Promoted = true;
                PromotedCategory = Process;
                ToolTip = 'Show requests scheduled for today.';

                trigger OnAction()
                begin
                    Rec.SetRange("Scheduled Date", Today());
                    Rec.SetRange(Status, Rec.Status::Scheduled);
                    CurrPage.Update(false);
                end;
            }

            action("Show All")
            {
                ApplicationArea = All;
                Caption = 'Show All';
                Image = ClearFilter;
                Promoted = true;
                PromotedCategory = Process;
                ToolTip = 'Show all phlebotomy requests.';

                trigger OnAction()
                begin
                    Rec.Reset();
                    CurrPage.Update(false);
                end;
            }
        }
    }

    trigger OnOpenPage()
    begin
        Rec.SetCurrentKey("Order Date", "Order Time");
        Rec.Ascending(false);
    end;

    trigger OnAfterGetRecord()
    begin
        SetStyleExpressions();
    end;

    trigger OnAfterGetCurrRecord()
    begin
        SetStyleExpressions();
    end;

    local procedure SetStyleExpressions()
    begin
        case Rec.Status of
            Rec.Status::Collected:
                StatusStyle := 'Favorable';
            Rec.Status::Failed:
                StatusStyle := 'Unfavorable';
            Rec.Status::"In Progress":
                StatusStyle := 'AttentionAccent';
            Rec.Status::Scheduled:
                StatusStyle := 'Standard';
            Rec.Status::"Pending":
                if Rec."Order Date" < Today() then
                    StatusStyle := 'Attention'
                else
                    StatusStyle := 'Standard';
            else
                StatusStyle := 'Standard';
        end;
    end;

    var
        StatusStyle: Text;
}