// table 50331 "Admission Header"
// {
//     DataClassification = ToBeClassified;

//     fields
//     {
//         field(1;"Admission No"; Code[50])
//         {
//             DataClassification = ToBeClassified;

//         }
//         field(2; "Patient No"; Code[50])
//         {
//             DataClassification = ToBeClassified;
//         }
//         field(3; "Doctor ID"; Code[50])
//         {
//             DataClassification = ToBeClassified;
//         }
//         field(4; "Admission Date"; Blob)
//         {
//             DataClassification = ToBeClassified;
//         }
//         field(5; "Ward"; Code[50])
//         {
//             DataClassification = ToBeClassified;
//         }
//         field(6; "Bed No"; Code[50])
//         {
//             DataClassification = ToBeClassified;
//         }
//         field(7; "Status"; Option)
//         {
//             DataClassification = ToBeClassified;
//             OptionMembers=Admitted,Transferred,Discharged;
//         }
//     }

//     keys
//     {
//         key(Pk; )
//         {
//             Clustered = true;
//         }
//     }

//     fieldgroups
//     {
//         // Add changes to field groups here
//     }

//     var
//         myInt: Integer;

//     trigger OnInsert()
//     begin

//     end;

//     trigger OnModify()
//     begin

//     end;

//     trigger OnDelete()
//     begin

//     end;

//     trigger OnRename()
//     begin

//     end;

// }