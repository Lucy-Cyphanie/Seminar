namespace SeminarMVC.Models
{
    public class SeminarRegistrationList
    {
        public string No { get; set; }
        public string Starting_Date { get; set; }
        public string Seminar_Name { get; set; }
        public string Status { get; set; }
        public int Duration { get; set; }
        public int Maximum_participants { get; set; }
        public int Registered_Participants { get; set; }
    }
}
