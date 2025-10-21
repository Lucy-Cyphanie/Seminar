using System.ComponentModel.DataAnnotations;

namespace SeminarMVC.Models
{
    public class RegistrationModel
    {
        public int SeminarId { get; set; }

        [Display(Name = "Seminar")]
        public string SeminarName { get; set; }

        [Display(Name = "Seminar Date")]
        public DateTime SeminarDate { get; set; }

        [Required(ErrorMessage = "Contact number is required")]
        [Display(Name = "Contact No.")]
        public string ContactNo { get; set; }

        [Required(ErrorMessage = "Participant name is required")]
        [Display(Name = "Participant Name")]
        public string ParticipantName { get; set; }

        [Required(ErrorMessage = "Email is required")]
        [EmailAddress(ErrorMessage = "Invalid email format")]
        public string Email { get; set; }

        [Phone(ErrorMessage = "Invalid phone format")]
        public string Phone { get; set; }

        public string Address { get; set; }

        [Display(Name = "Address 2")]
        public string Address2 { get; set; }

        public string City { get; set; }

        [Display(Name = "Post Code")]
        public string PostCode { get; set; }

        public string County { get; set; }

        [Display(Name = "Country/Region")]
        public string CountryRegionCode { get; set; }

        [Required]
        [Display(Name = "Payment Method")]
        public PaymentMethod PaymentMethod { get; set; }

        [Display(Name = "Bill-to Customer No.")]
        public string BillToCustomerNo { get; set; }

        [Display(Name = "Bill-to Customer Name")]
        public string BillToCustomerName { get; set; }

        [Display(Name = "Company Name")]
        public string CompanyName { get; set; }

        public bool IsNewContact { get; set; }

        public bool RequireCustomerCreation { get; set; }
    }

    public class ContactLookupViewModel
    {
        public string ContactNo { get; set; }
        public string Name { get; set; }
        public string Email { get; set; }
        public string Phone { get; set; }
        public string CompanyName { get; set; }
        public string CompanyNo { get; set; }
        public bool HasLinkedCustomer { get; set; }
        public string CustomerNo { get; set; }
        public PaymentMethod SuggestedPaymentMethod { get; set; }
    }

    public class ContactCreateViewModel
    {
        [Required(ErrorMessage = "Name is required")]
        public string Name { get; set; }

        [Required(ErrorMessage = "Email is required")]
        [EmailAddress]
        public string Email { get; set; }

        [Phone]
        public string Phone { get; set; }

        public string Address { get; set; }
        public string Address2 { get; set; }
        public string City { get; set; }
        public string PostCode { get; set; }
        public string County { get; set; }
        public string CountryRegionCode { get; set; }
        public string CompanyName { get; set; }
    }

    public enum PaymentMethod
    {
        [Display(Name = "Self Pay")]
        SelfPay = 0,

        [Display(Name = "Company Pays")]
        CompanyPays = 1
    }
}


