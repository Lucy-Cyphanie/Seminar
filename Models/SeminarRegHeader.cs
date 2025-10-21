namespace SeminarMVC.Models
{
    public class SeminarRegHeader
    {
            public string No { get; set; }
            public string Starting_Date { get; set; }
            public string Seminar_No { get; set; }
            public string Seminar_Name { get; set; }
            public string Instructor_Resource_No { get; set; }
            public string Instructor_Name { get; set; }
            public string Posting_Date { get; set; }
            public string Document_Date { get; set; }
            public string Status { get; set; }
            public int Duration { get; set; }
            public int Minimum_participants { get; set; }
            public int Maximum_participants { get; set; }
            public string Room_Resource_No { get; set; }
            public string Seminar_Room_Name { get; set; }
            public string Seminar_Room_Address { get; set; }
            public string Seminar_Room_Address2 { get; set; }
            public string Seminar_Room_Post_Code { get; set; }
            public string Seminar_Room_City { get; set; }
            public string Seminar_Room_Country_Code { get; set; }
            public string Seminar_Room_County { get; set; }
            public string Gen_Prod_Posting_Group { get; set; }
            public string VAT_Prod_Posting_Group { get; set; }
            public int Seminar_Price { get; set; }
    }



}
