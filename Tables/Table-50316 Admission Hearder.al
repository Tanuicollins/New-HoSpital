// table 50316 "Admission Header"
// {
//     DataClassification = CustomerContent;
//     Caption = 'Admission Header';
//     // LookupPageId = "Admission List";
//     // DrillDownPageId = "Admission List";



//     fields
//     {
//         field(1; "Admission No."; Code[20])
//         {
//             DataClassification = CustomerContent;
//             Caption = 'Admission No.';
//             NotBlank = true;
//         }
//         field(2; "Patient No."; Code[20])
//         {
//             DataClassification = CustomerContent;
//             Caption = 'Patient No.';
//             TableRelation = Patient;
//             NotBlank = true;

//             trigger OnValidate()
//             var
//                 Patient: Record Patient;
//             begin
//                 if Patient.Get("Patient No.") then
//                     "Patient Name" := Patient.Name
//                 else
//                     "Patient Name" := '';
//             end;
//         }
//         field(3; "Patient Name"; Text[100])
//         {
//             DataClassification = CustomerContent;
//             Caption = 'Patient Name';
//             Editable = false;
//         }
//         field(4; "Admission Date"; Date)
//         {
//             DataClassification = CustomerContent;
//             Caption = 'Admission Date';
//         }
//         field(5; "Admission Time"; Time)
//         {
//             DataClassification = CustomerContent;
//             Caption = 'Admission Time';
//         }
//         // field(6; "Ward No."; Code[20])
//         // {
//         //     DataClassification = CustomerContent;
//         //     Caption = 'Ward No.';
//         //     TableRelation = Ward;

//         //     trigger OnValidate()
//         //     var
//         //         Ward: Record Ward;
//         //     begin
//         //         if Ward.Get("Ward No.") then
//         //             "Ward Name" := Ward.Description
//         //         else
//         //             "Ward Name" := '';
//         //     end;
//         // }
//         field(7; "Ward Name"; Text[100])
//         {
//             DataClassification = CustomerContent;
//             Caption = 'Ward Name';
//             Editable = false;
//         }
//         field(8; "Bed No."; Code[20])
//         {
//             DataClassification = CustomerContent;
//             Caption = 'Bed No.';
//         }
//         field(9; "Admitting Physician"; Code[20])
//         {
//             DataClassification = CustomerContent;
//             Caption = 'Admitting Physician';
//             TableRelation = "Resource" where(Type = const(Person));
//         }
//         field(10; "Primary Diagnosis"; Text[250])
//         {
//             DataClassification = CustomerContent;
//             Caption = 'Primary Diagnosis';
//         }
//         field(11; "Secondary Diagnosis"; Text[250])
//         {
//             DataClassification = CustomerContent;
//             Caption = 'Secondary Diagnosis';
//         }
//         field(12; "Admission Notes"; Text[500])
//         {
//             DataClassification = CustomerContent;
//             Caption = 'Admission Notes';
//         }
//         field(13; Status; Option)
//         {
//             DataClassification = CustomerContent;
//             Caption = 'Status';
//             OptionMembers = Open,Released,Discharged;
//             OptionCaption = 'Open,Released,Discharged';
//             // DefaultValue = Open;
//         }
//         field(14; "Discharge Date"; Date)
//         {
//             DataClassification = CustomerContent;
//             Caption = 'Discharge Date';
//             Editable = false;
//         }
//         field(15; "Discharge Time"; Time)
//         {
//             DataClassification = CustomerContent;
//             Caption = 'Discharge Time';
//             Editable = false;
//         }
//         field(16; "Created By"; Code[50])
//         {
//             DataClassification = EndUserIdentifiableInformation;
//             Caption = 'Created By';
//             Editable = false;
//         }
//         field(17; "Created DateTime"; DateTime)
//         {
//             DataClassification = CustomerContent;
//             Caption = 'Created DateTime';
//             Editable = false;
//         }
//         field(18; "Last Modified By"; Code[50])
//         {
//             DataClassification = EndUserIdentifiableInformation;
//             Caption = 'Last Modified By';
//             Editable = false;
//         }
//         field(19; "Last Modified DateTime"; DateTime)
//         {
//             DataClassification = CustomerContent;
//             Caption = 'Last Modified DateTime';
//             Editable = false;
//         }
//     }

//     keys
//     {
//         key(PK; "Admission No.")
//         {
//             Clustered = true;
//         }
//         key(Patient; "Patient No.", "Admission Date") { }
//         key(Status; Status, "Admission Date") { }
//         // key(Ward; "Ward No.", "Bed No.") { }
//     }

//     trigger OnInsert()
//     var
//         humanresource: Record "Human Resources Setup";
//         Noseries: Codeunit "No. Series";
//     begin
//         if "Admission No." = '' then
//             humanresource.TestField("Patient No.");



//     end;

//     trigger OnModify()
//     begin
//         "Last Modified By" := UserId;
//         "Last Modified DateTime" := CurrentDateTime;
//     end;
// }