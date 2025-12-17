page 50301 "Hospital Role Center"
{
    PageType = RoleCenter;
    Caption = 'Hospital Management Role Center';

    layout
    {
        area(RoleCenter)
        {

            part(Headline; "Headline RC Administrator")
            {
                ApplicationArea = All;
            }

            part(HospitalActivities; "Hospital Activities")
            {
                ApplicationArea = All;
                Caption = 'Hospital Activities';
            }
            part(FinanceActivitiesPart; "Finance Activities")
            {
                ApplicationArea = All;
            }


            part(PatientStatus; "Patient Status Part")
            {
                ApplicationArea = All;
                Caption = 'Patient Status Overview';
            }

            part(QuickActions; "Hospital Quick Actions")
            {
                ApplicationArea = All;
                Caption = 'Quick Actions';
            }


        }
    }

    actions
    {
        area(Creation)
        {
            action(NewPatientRegistration)
            {
                ApplicationArea = All;
                Caption = 'New Patient Registration';
                Image = NewCustomer;
                RunObject = page "Patient Card";
                RunPageMode = Create;
                ToolTip = 'Register a new patient in the system.';
            }

            action(NewAppointment)
            {
                ApplicationArea = All;
                Caption = 'New Appointment';
                Image = Calendar;
                // RunObject = page "Appointment Card";
                RunPageMode = Create;
                ToolTip = 'Schedule a new appointment.';
            }

            action(EmergencyAdmission)
            {
                ApplicationArea = All;
                Caption = 'Emergency Admission';
                // RunObject = page "Emergency Admission Card";
                RunPageMode = Create;
                ToolTip = 'Create emergency admission for patient.';
            }

            action(NewLabTest)
            {
                ApplicationArea = All;
                Caption = 'New Lab Test';
                // RunObject = page "Lab Test Card";
                RunPageMode = Create;
                ToolTip = 'Request new laboratory test.';
            }
        }
        area(Sections)
        {
            group(Appointment)
            {
                Caption = 'Appointment Management';


                action(AppointmentsSection)
                {
                    ApplicationArea = All;
                    Caption = 'Appointments';
                    Image = Calendar;
                    RunObject = page "Appointment List";
                    ToolTip = 'View and manage all appointments.';
                }


            }
            group(PatientManagement)
            {
                Caption = 'Patient Management';
                group(Patient)
                {
                    action(PatientsSection)
                    {
                        ApplicationArea = All;
                        Caption = 'Patients Registration';
                        Image = Customer;
                        RunObject = page "Registration Patient List";
                        ToolTip = 'View and manage all patients.';
                    }
                    action(PatientRegistrationSection)
                    {
                        ApplicationArea = All;
                        Caption = 'Registered Patients';
                        Image = NewCustomer;
                        RunObject = page "Patient Customer List";
                        ToolTip = 'Manage patient registrations.';
                    }



                    // Action to open your Triage List page
                    action(TriageQueue)
                    {
                        ApplicationArea = All;
                        Caption = 'Triage List';
                        Image = CheckList;
                        RunObject = Page "Triage List";
                        ToolTip = 'Open the list of patients waiting for triage.';
                    }

                }


            }


            group(Doctor)
            {
                Caption = 'Doctor Station';


                // Main Dashboard and Patient Overview
                group(PatientOverviewGroup)
                {
                    Caption = 'Patient Overview';

                    action(MyPatients)
                    {
                        ApplicationArea = All;
                        Caption = 'My Patients';
                        Image = Customer;
                        RunObject = page "Doctor Patient List";
                        ToolTip = 'View patients assigned to you.';
                    }

                    action(NewConsultations)
                    {
                        ApplicationArea = All;
                        Caption = 'New Consultations';
                        Image = NewCustomer;
                        RunObject = page "New Consultation List";
                        ToolTip = 'Patients waiting for initial doctor consultation.';
                    }

                    action(FollowUpPatients)
                    {
                        ApplicationArea = All;
                        Caption = 'Follow-up Patients';

                        RunObject = page "Follow-up Patient List";
                        ToolTip = 'Patients requiring follow-up consultation.';
                    }
                }

                group(OrdersGroup)
                {
                    Caption = 'Orders & Prescriptions';


                    action(InvestigationProcedure)
                    {
                        ApplicationArea = All;
                        Caption = 'Investigations & Procedures';

                        RunObject = page "Investigation Procedure List";
                        ToolTip = 'Order and track investigations and procedures.';
                    }

                    action(PrescriptionMedicine)
                    {
                        ApplicationArea = All;
                        Caption = 'Prescriptions';
                        RunObject = page "Prescription List";
                        ToolTip = 'Manage medication prescriptions and orders.';
                    }

                    action(LabDashboard)
                    {
                        ApplicationArea = All;
                        Caption = 'Lab Results Dashboard';
                        RunObject = page "Lab Results Dashboard";
                        ToolTip = 'Monitor and review laboratory test results';
                    }


                }

                // Patient Management
                group(PatientManagementGroup)
                {
                    Caption = 'Patient Management';


                    action(AdmissionOrders)
                    {
                        ApplicationArea = All;
                        Caption = 'Admission Orders';
                        RunObject = page "Admission Card";
                        ToolTip = 'Manage patient admission orders.';
                    }



                    action(ReferToSpecialist)
                    {
                        ApplicationArea = All;
                        Caption = 'Refer to Specialist';
                        RunObject = page "Specialist Referral List";
                        ToolTip = 'Refer patients to specialist doctors.';
                    }

                    action(ReferToAdmission)
                    {
                        ApplicationArea = All;
                        Caption = 'Refer to Admission';
                        RunObject = page "Admission Referral List";
                        ToolTip = 'Refer patients to Admission.';
                    }
                    action(Surgery)
                    {
                        ApplicationArea = All;
                        Caption = 'Surgery request';
                        RunObject = page "Surgery Request List";
                        ToolTip = 'Refer patients to Admission.';
                    }
                    action(ReferOutside)
                    {
                        ApplicationArea = All;
                        Caption = 'Refer to outside Hospital';
                        RunObject = page "External Referral List";
                        ToolTip = 'Refer patients to Admission.';
                    }
                }



            }



            group(Laboratory)
            {
                Caption = 'Laboratory';


                action(LabTestRequestsSection)
                {
                    ApplicationArea = All;
                    Caption = 'Lab Test Requests';
                    RunObject = page "Lab Test Request List";
                    ToolTip = 'View laboratory test requests.';
                }
                // action(LabDasd)
                // {
                //     ApplicationArea = All;
                //     Caption = 'Lab Results Dashboard';
                //     RunObject = page "Doctors Lab Dashboard";
                //     ToolTip = 'Monitor and review laboratory test results';
                // }
                action(LabTestPartial)
                {
                    ApplicationArea = All;
                    Caption = 'Lab Partial sample';
                    Image = Calendar;
                    RunObject = page "Lab Partial Sample List";
                    ToolTip = 'Manage phlebotomy collection schedule.';
                }



                action(LabSampleCollected)
                {
                    ApplicationArea = All;
                    Caption = ' Sample Collected';
                    Image = Worksheet;
                    RunObject = page "lab Sample Collected List";
                    ToolTip = 'View daily phlebotomy worklist and assignments.';
                }
                action(LabDispatched)
                {
                    ApplicationArea = All;
                    Caption = 'Dispatched Sample';
                    Image = Worksheet;
                    RunObject = page "Lab Dispatched Sample List";
                    ToolTip = 'View daily phlebotomy worklist and assignments.';
                }


            }
            group(Phlebotom)
            {
                Caption = 'Phlebotomy';


                action(PhlebotomyRequestsSection)
                {
                    ApplicationArea = All;
                    Caption = 'Phlebotomy Requests';
                    RunObject = page "Phlebotomy Request List";
                    ToolTip = 'View phlebotomy blood collection requests.';
                }

                action(PhlebotomyPartial)
                {
                    ApplicationArea = All;
                    Caption = 'Phlebotomy Partial sample';
                    Image = Calendar;
                    RunObject = page "Phlebotomy Partial List";
                    ToolTip = 'Manage phlebotomy collection schedule.';
                }



                action(PhlebotomySampleCollected)
                {
                    ApplicationArea = All;
                    Caption = ' Sample Collected';
                    Image = Worksheet;
                    RunObject = page "Phlebotomy Collected List";
                    ToolTip = 'View daily phlebotomy worklist and assignments.';
                }
                action(PhlebotomyDispatched)
                {
                    ApplicationArea = All;
                    Caption = 'Dispatched Sample';
                    Image = Worksheet;
                    RunObject = page "Phlebotomy Dispatched List";
                    ToolTip = 'View daily phlebotomy worklist and assignments.';
                }
            }

            group(Radiology)
            {
                Caption = 'Radiology';


                action(RadiologyRequestsSection)
                {
                    ApplicationArea = All;
                    Caption = 'Radiology Requests';
                    Image = Picture;
                    RunObject = page "Radiology Requests";
                    ToolTip = 'View radiology requests.';
                }

                action(RadiologyPartial)
                {
                    ApplicationArea = All;
                    Caption = 'Radiology Partial Samples';
                    Image = Calendar;
                    RunObject = page "Radiology Partial Sample";
                    ToolTip = 'Manage radiology partial samples collection schedule.';
                }
                action(RadiologyCollected)
                {
                    ApplicationArea = All;
                    Caption = 'Sample Collected';
                    Image = Worksheet;
                    RunObject = page "Radiology Collected Samples";
                    ToolTip = 'View collected radiology samples.';
                }
                action(RadiologyDispatched)
                {
                    ApplicationArea = All;
                    Caption = 'Dispatched Sample';
                    Image = Worksheet;
                    RunObject = page "Radiology Dispatched Samples";
                    ToolTip = 'View dispatched radiology samples.';
                }
            }

            group(Inpatient)
            {
                Caption = 'Inpatient Management';


                group(InpatientManage)
                {
                    Caption = 'Inpatient Management';


                    action(PatientRegistration1)
                    {
                        ApplicationArea = All;
                        Caption = 'Patient Registration';
                        Image = NewCustomer;
                        RunObject = page "Registration Patient List";
                        ToolTip = 'Register new patients and manage patient information.';
                    }

                    action(PatientAdmission)
                    {
                        ApplicationArea = All;
                        Caption = 'Patient Admission';
                        Image = CheckList;
                        RunObject = page "Admission List";
                        ToolTip = 'Admit patients to the hospital and manage admissions.';
                    }


                    action(AdmissionRequest)
                    {
                        ApplicationArea = All;
                        Caption = 'Admission Request';
                        // RunObject = page "Admission Request List";
                        ToolTip = 'View and process admission requests from emergency or OPD.';
                    }

                    action(DischargeSummary)
                    {
                        ApplicationArea = All;
                        Caption = 'Discharge Summary';
                        Image = Completed;
                        RunObject = page "Discharge List";
                        ToolTip = 'Prepare and review discharge summaries.';

                    }

                    action(InpatientListSection)
                    {
                        ApplicationArea = All;
                        Caption = 'Inpatients';
                        Image = Customer;
                        // RunObject = page "Inpatient List";
                        ToolTip = 'View current inpatients and their status.';
                    }
                }
                action(NurseStationSection)
                {
                    ApplicationArea = All;
                    Caption = 'Nurse Station';
                    Image = User;
                    RunObject = page "Nursing Assessment List";
                    ToolTip = 'Nurse station management dashboard.';
                }

                action(WardManagementSection)
                {
                    ApplicationArea = All;
                    Caption = 'Ward Management';
                    Image = Warehouse;
                    RunObject = page "Pharmacy Setup";
                    ToolTip = 'Manage hospital wards.';
                }
                group(BedManage)
                {
                    action(BedManagementSection)
                    {
                        ApplicationArea = All;
                        Caption = 'Bed Management';
                        Image = Map;
                        // RunObject = page "Bed Availability";
                        ToolTip = 'Manage bed availability and assignments.';
                    }
                    action(BedStatus)
                    {
                        ApplicationArea = All;
                        Caption = 'Bed Status';
                        Image = Map;
                        // RunObject = page "Bed Availability";
                        ToolTip = 'View current bed availability and occupancy status.';
                    }
                    action(BedTransfer)
                    {
                        ApplicationArea = All;
                        Caption = 'Bed Transfer';
                        RunObject = page "Patient Transfer";
                        ToolTip = 'Transfer patients between different beds or wards.';
                    }
                }
            }

            group("Patient Financials")
            {
                Caption = 'Patient Financials';

                action("Patient Accounts")
                {
                    Caption = 'Patient Accounts';
                    Image = Customer;
                    RunObject = page "Patient Customer List";
                    RunPageView = where("Is Patient" = Const(true));
                    ApplicationArea = All;
                }

                action("Fee Templates")
                {
                    Caption = 'Fee Templates';
                    Image = Template;
                    // RunObject = page "Fee Template List";
                    ApplicationArea = All;
                }

                action("Pending Fee Invoices")
                {
                    Caption = 'Pending Fee Invoices';
                    Image = Invoice;
                    RunObject = page "Sales Invoice List";
                    RunPageView = where("Document Type" = const(Invoice),
                                      Status = const(open),
                                      "Sell-to Customer No." = filter('C00*'));
                    ApplicationArea = All;
                }
            }

            group("Financial Operations")
            {
                Caption = 'Financial Operations';

                action("Create Fee Invoices")
                {
                    Caption = 'Create Fee Invoices';
                    Image = CreateDocument;
                    //RunObject = page "Fee Invoice Batch";
                    ApplicationArea = All;
                }

                action("Payment Processing")
                {
                    Caption = 'Payment Processing';
                    Image = Payment;
                    RunObject = page "Cash Receipt Journal";
                    ApplicationArea = All;
                }

                action("Customer Ledger")
                {
                    Caption = 'Customer Ledger';
                    Image = CustomerLedger;
                    RunObject = page "Customer Ledger Entries";
                    RunPageView = where("Customer No." = filter('C00*'));
                    ApplicationArea = All;
                }
            }

            group(EmergencyDepartmen)
            {
                Caption = 'Emergency Department';


                action(EDTriage)
                {
                    ApplicationArea = All;
                    Caption = 'ED Triage';
                    RunObject = page "ED Triage List";
                    ToolTip = 'Manage emergency department triage.';
                }

                action(EDPatients)
                {
                    ApplicationArea = All;
                    Caption = 'ED Patients';
                    RunObject = page "ED Patient List";
                    ToolTip = 'View current emergency department patients.';
                }

                action(EDProcedures)
                {
                    ApplicationArea = All;
                    Caption = 'ED Procedures';
                    // RunObject = page "ED Procedure List";
                    ToolTip = 'Manage emergency procedures.';
                }
            }
            group("Patient Financial Reports")
            {
                Caption = 'Patient Financial Reports';

                action("Aged Patient Receivables")
                {
                    Caption = 'Aged Patient Receivables';
                    RunObject = report "Aged Accounts Receivable";
                    ApplicationArea = All;
                }

                action("Patient Balances")
                {
                    Caption = 'Patient Balances';
                    RunObject = report "Customer - Balance to Date";
                    ApplicationArea = All;
                }

                action("Patient Transaction History")
                {
                    Caption = 'Patient Transaction History';
                    Image = List;
                    RunObject = report "Customer - Detail Trial Bal.";
                    ApplicationArea = All;
                }

                action("Patient  Statements")
                {
                    Caption = 'Patient Statements';
                    Image = SendTo;
                    RunObject = report "Customer Statement";
                    ApplicationArea = All;
                }


            }


        }


        area(Processing)
        {
            group(AppointmentManagement)
            {
                Caption = 'Appointment Management';
                Image = Calendar;

                action(AppointmentList)
                {
                    ApplicationArea = All;
                    Caption = 'Appointments';
                    Image = Calendar;
                    RunObject = page "Appointment List";
                    ToolTip = 'View and manage all appointments.';
                }

                action(AppointmentSchedule)
                {
                    ApplicationArea = All;
                    Caption = 'Appointment Schedule';
                    Image = Calendar;
                    // RunObject = page "Appointment Schedule";
                    ToolTip = 'View appointment schedule.';
                }

                action(DoctorSchedules)
                {
                    ApplicationArea = All;
                    Caption = 'Doctor Schedules';
                    Image = User;
                    // RunObject = page "Doctor Schedule List";
                    ToolTip = 'Manage doctor schedules.';
                }
            }

            group(PatientRegistration)
            {
                Caption = 'Patient Registration';
                Image = Customer;

                action(PatientList)
                {
                    ApplicationArea = All;
                    Caption = 'Patients';
                    Image = Customer;
                    RunObject = page "Registration Patient List";
                    ToolTip = 'View and manage all patients.';
                }

                action(RegistrationQueue)
                {
                    ApplicationArea = All;
                    Caption = 'Registration Queue';
                    // RunObject = page "Registration Queue";
                    ToolTip = 'View patients waiting for registration.';
                }

                action(AdmissionList)
                {
                    ApplicationArea = All;
                    Caption = 'Admissions';
                    Image = CheckList;
                    // RunObject = page "Admission List";
                    ToolTip = 'View current admissions.';
                }
            }

            group(EmergencyDepartment)
            {
                Caption = 'Emergency Department';

                action(EmergencyTriage)
                {
                    ApplicationArea = All;
                    Caption = 'Emergency Triage';
                    // RunObject = page "Emergency Triage List";
                    ToolTip = 'Manage emergency triage.';
                }

                action(ProcedureRoom)
                {
                    ApplicationArea = All;
                    Caption = 'Procedure Room';
                    // RunObject = page "Procedure Room Schedule";
                    ToolTip = 'Manage procedure room schedule.';
                }

                action(OperationTheater)
                {
                    ApplicationArea = All;
                    Caption = 'Operation Theater';
                    // RunObject = page "Operation Theater Schedule";
                    ToolTip = 'Manage operation theater schedule.';
                }

                action(Phlebotomy)
                {
                    ApplicationArea = All;
                    Caption = 'Phlebotomy';
                    // RunObject = page "Phlebotomy List";
                    ToolTip = 'Manage blood collection procedures.';
                }
            }

            group(InpatientManagement)
            {
                Caption = 'Inpatient Management';


                action(InpatientList)
                {
                    ApplicationArea = All;
                    Caption = 'Inpatients';
                    Image = Customer;
                    // RunObject = page "Inpatient List";
                    ToolTip = 'View current inpatients.';
                }

                action(NurseStation)
                {
                    ApplicationArea = All;
                    Caption = 'Nurse Station';
                    Image = User;
                    // RunObject = page "Nurse Station Dashboard";
                    ToolTip = 'Nurse station management dashboard.';
                }
                group(Notes)
                {
                    action(Nursenotes)
                    {
                        ApplicationArea = All;
                        Caption = 'Nurse Notes';
                        Image = Warehouse;
                        // RunObject = page "Ward List";

                    }

                    action(DoctorNotes)
                    {
                        ApplicationArea = All;
                        Caption = 'Doctor Notes';
                        Image = Map;
                        // RunObject = page "Bed Availability";

                    }
                    action(DoctorAdvice)
                    {
                        ApplicationArea = All;
                        Caption = 'Doctor Notes';
                        Image = Map;
                        // RunObject = page "Bed Availability";

                    }
                }

                action(WardManagement)
                {
                    ApplicationArea = All;
                    Caption = 'Ward Management';
                    Image = Warehouse;
                    // RunObject = page "Ward List";
                    ToolTip = 'Manage hospital wards.';
                }

                action(BedManagement)
                {
                    ApplicationArea = All;
                    Caption = 'Bed Management';
                    Image = Map;
                    //RunObject = page "Bed Availability";
                    ToolTip = 'Manage bed availability and assignments.';
                }
            }

            group(InsuranceManagement)
            {
                Caption = 'Insurance';
                Image = Insurance;

                action(InsuranceClaims)
                {
                    ApplicationArea = All;
                    Caption = 'Insurance Claims';
                    Image = Insurance;
                    // RunObject = page "Insurance Claim List";
                    ToolTip = 'Manage insurance claims.';
                }

                action(PreAuthorization)
                {
                    ApplicationArea = All;
                    Caption = 'Pre-Authorization';
                    Image = Approval;
                    // RunObject = page "Pre-Authorization List";
                    ToolTip = 'Manage insurance pre-authorizations.';
                }

                action(InsuranceProviders)
                {
                    ApplicationArea = All;
                    Caption = 'Insurance Providers';
                    Image = Bank;
                    // RunObject = page "Insurance Provider List";
                    ToolTip = 'Manage insurance providers.';
                }
            }

            group(LaboratoryManagement)
            {
                Caption = 'Laboratory';


                action(LabTestRequests)
                {
                    ApplicationArea = All;
                    Caption = 'Lab Test Requests';
                    // RunObject = page "Lab Test Request List";
                    ToolTip = 'View laboratory test requests.';
                }

                action(SampleAcknowledge)
                {
                    ApplicationArea = All;
                    Caption = 'Sample Acknowledge';
                    Image = Approve;
                    // RunObject = page "Sample Acknowledgement List";
                    ToolTip = 'Acknowledge received samples.';
                }

                action(SampleStatus)
                {
                    ApplicationArea = All;
                    Caption = 'Sample Status';
                    Image = Status;
                    // RunObject = page "Sample Status List";
                    ToolTip = 'Track sample status.';
                }

                action(ResultEntry)
                {
                    ApplicationArea = All;
                    Caption = 'Result Entry';

                    // RunObject = page "Result Entry List";
                    ToolTip = 'Enter laboratory results.';
                }

                action(ResultAttached)
                {
                    ApplicationArea = All;
                    Caption = 'Result Attached';
                    Image = Attach;
                    // RunObject = page "Result Attachment List";
                    ToolTip = 'Attach laboratory results.';
                }

                action(ResultFinalization)
                {
                    ApplicationArea = All;
                    Caption = 'Result Finalization';
                    // RunObject = page "Result Finalization List";
                    ToolTip = 'Finalize laboratory results.';
                }

                action(CancelResultFinalization)
                {
                    ApplicationArea = All;
                    Caption = 'Cancel Result Finalization';
                    Image = Cancel;
                    // RunObject = page "Cancel Result Finalization List";
                    ToolTip = 'Cancel finalized laboratory results.';
                }
            }

            group(RadiologyManagement)
            {
                Caption = 'Radiology';
                Image = Picture;

                action(RadiologyRequests)
                {
                    ApplicationArea = All;
                    Caption = 'Radiology Requests';
                    Image = Picture;
                    // RunObject = page "Radiology Request List";
                    ToolTip = 'View radiology requests.';
                }

                action(RadiologySchedule)
                {
                    ApplicationArea = All;
                    Caption = 'Radiology Schedule';
                    Image = Calendar;
                    // RunObject = page "Radiology Schedule";
                    ToolTip = 'Manage radiology schedule.';
                }

                action(RadiologyResult)
                {
                    ApplicationArea = All;
                    Caption = 'Radiology Results';
                    Image = Completed;
                    // RunObject = page "Radiology Result List";
                    ToolTip = 'View radiology results.';
                }
            }

            group(LinenLaundry)
            {
                Caption = 'Linen and Laundry';
                Image = Inventory;

                action(LinenInventory)
                {
                    ApplicationArea = All;
                    Caption = 'Linen Inventory';
                    Image = Inventory;
                    // RunObject = page "Linen Inventory List";
                    ToolTip = 'Manage linen inventory.';
                }

                action(LaundryRequests)
                {
                    ApplicationArea = All;
                    Caption = 'Laundry Requests';
                    // RunObject = page "Laundry Request List";
                    ToolTip = 'Manage laundry requests.';
                }

                action(LinenDistribution)
                {
                    ApplicationArea = All;
                    Caption = 'Linen Distribution';
                    // RunObject = page "Linen Distribution List";
                    ToolTip = 'Manage linen distribution.';
                }
            }

            group(DischargeManagement)
            {
                Caption = 'Discharge Summary';

                action(DischargeList)
                {
                    ApplicationArea = All;
                    Caption = 'Discharge List';
                    // RunObject = page "Discharge List";
                    ToolTip = 'View discharge summaries.';
                }

                action(DischargePlanning)
                {
                    ApplicationArea = All;
                    Caption = 'Discharge Planning';
                    Image = Planning;
                    // RunObject = page "Discharge Planning List";
                    ToolTip = 'Manage discharge planning.';
                }

                action(BillingFinalization)
                {
                    ApplicationArea = All;
                    Caption = 'Billing Finalization';
                    // RunObject = page "Billing Finalization List";
                    ToolTip = 'Finalize patient billing.';
                }
            }
        }

        area(Reporting)
        {
            group(HospitalReports)
            {
                Caption = 'Hospital Reports';
                Image = Report;

                action(PatientCensusReport)
                {
                    ApplicationArea = All;
                    Caption = 'Patient Census Report';
                    Image = Report;
                    // RunObject = report "Patient Census Report";
                    ToolTip = 'Generate patient census report.';
                }

                action(AdmissionDischargeReport)
                {
                    ApplicationArea = All;
                    Caption = 'Admission/Discharge Report';
                    Image = Report;
                    // RunObject = report "Admission Discharge Report";
                    ToolTip = 'Generate admission and discharge report.';
                }

                action(LaboratoryReport)
                {
                    ApplicationArea = All;
                    Caption = 'Laboratory Report';
                    Image = Report;
                    // RunObject = report "Laboratory Test Report";
                    ToolTip = 'Generate laboratory test report.';
                }

                action(EmergencyReport)
                {
                    ApplicationArea = All;
                    Caption = 'Emergency Department Report';
                    Image = Report;
                    // RunObject = report "Emergency Department Report";
                    ToolTip = 'Generate emergency department report.';
                }
            }
        }

        area(Embedding)
        {
            action(DoctorManagement)
            {
                ApplicationArea = All;
                Caption = 'Doctors';
                Image = User;
                RunObject = page "Doctor List1";
                ToolTip = 'Manage doctors and medical staff.';
            }

            action(InventoryManagement)
            {
                ApplicationArea = All;
                Caption = 'Medical Inventory';
                Image = Inventory;
                // RunObject = page "Medical Inventory List";
                ToolTip = 'Manage medical inventory.';
            }

            action(Pharmacy)
            {
                ApplicationArea = All;
                Caption = 'Pharmacy';
                // RunObject = page "Pharmacy Order List";
                ToolTip = 'Manage pharmacy orders.';
            }
            group(Medicine)
            {
                Caption = 'Medicine Management';

                action(Medicines)
                {
                    ApplicationArea = All;
                    Caption = 'Medicines';
                    Image = Item;
                    RunObject = Page "Medicine List";
                    ToolTip = 'View and manage medicines.';
                }
                action(MedicineManufacturers)
                {
                    ApplicationArea = All;
                    Caption = 'Billing';
                    Image = Vendor;
                    RunObject = Page "Billing List";
                    ToolTip = 'View and manage medicine manufacturers.';
                }
                action(SalesOrders)
                {
                    ApplicationArea = All;
                    Caption = 'Sales Orders';
                    Image = List;

                    RunObject = Page "Sales Order List";
                    ToolTip = 'View all sales orders.';
                }
            }


            group(Setup)
            {
                action(HospitalSetup)
                {
                    ApplicationArea = All;
                    Caption = 'Hospital Setup';
                    Image = Setup;
                    // RunObject = page "Hospital Management Setup";
                    ToolTip = 'Configure hospital management settings.';
                }

                action(MedicalCodes)
                {
                    ApplicationArea = All;
                    Caption = 'Pharmacy Setup';
                    Image = CodesList;
                    RunObject = page "Pharmacy Setup";
                    ;
                    ToolTip = 'Manage medical codes and classifications.';
                }


                action(DepartmentSetup)
                {
                    ApplicationArea = All;
                    Caption = 'Department Setup';
                    Image = Setup;
                    // RunObject = page "Department List";
                    ToolTip = 'Configure hospital departments.';
                }
                action(Investigation)
                {
                    ApplicationArea = All;
                    Caption = 'Investigation procedure';
                    Image = Setup;
                    RunObject = page "Investigation Procedure ";
                    ToolTip = 'Configure Investigation Department.';
                }
            }
        }
    }
}
