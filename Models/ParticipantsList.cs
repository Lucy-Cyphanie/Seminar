namespace SeminarMVC.Models
{
    public class ParticipantsList
    {
            public string No { get; set; }
            public string Name { get; set; }
            public string Phone_No { get; set; }
            public string E_Mail { get; set; }
            public string Payment_Method { get; set; }
            public string Bill_to_Customer_No { get; set; }
            public string Company_Name { get; set; }
    }
    public class Contact
    {
        public string No { get; set; }
        public string Name { get; set; }
        public string Email { get; set; }
        public string Phone { get; set; }
        public string Address { get; set; }
        public string Address2 { get; set; }
        public string City { get; set; }
        public string PostCode { get; set; }
        public string County { get; set; }
        public string CountryRegionCode { get; set; }
        public string Type { get; set; }
        public string CompanyNo { get; set; }
    }
    public class Customer
    {
        public string No { get; set; }
        public string Name { get; set; }
        public string Email { get; set; }
        public string Phone { get; set; }
        public string Address { get; set; }
        public string Address2 { get; set; }
        public string City { get; set; }
        public string PostCode { get; set; }
        public string County { get; set; }
        public string CountryRegionCode { get; set; }
    }
}
