using Microsoft.AspNetCore.Mvc;
using Newtonsoft.Json;
using Newtonsoft.Json.Linq;
using SeminarMVC.Models;
using System.Text;

namespace SeminarMVC.Controllers
{

        public class RegistrationController : Controller
        {
            private readonly IHttpClientFactory _clientFactory;
            private const string BCApiBaseUrl = "http://desktop-qo3i89i:7048/BC260/ODataV4/Company('CRONUS%20International%20Ltd.')/";

            public RegistrationController(IHttpClientFactory clientFactory)
            {
                _clientFactory = clientFactory;
            }

            // GET: Registration/Register/{seminarNo}
            public IActionResult Register(string seminarNo)
            {
                var model = new RegistrationModel
                {
                    SeminarNo = seminarNo,
                    IsCompanyPaying = false // Default to self-pay
                };
                return View(model);
            }

            // POST: Registration/Register
            [HttpPost]
            [ValidateAntiForgeryToken]
            public async Task<IActionResult> Register(RegistrationModel model)
            {
                if (!ModelState.IsValid)
                {
                    return View(model);
                }

                try
                {
                    // 1. First create or find the contact in BC
                    var contactId = await CreateOrFindContact(model);

                    // 2. Then create the participant record
                    var participantData = new
                    {
                        SeminarNo = model.SeminarNo,
                        ContactNo = contactId,
                        Name = model.FullName,
                        PhoneNo = model.PhoneNumber,
                        Email = model.Email,
                        Address = model.Address,
                        City = model.City,
                        PostCode = model.PostalCode,
                        PaymentMethod = model.IsCompanyPaying ? "Company Pays" : "Self Pay",
                        CompanyName = model.IsCompanyPaying ? model.CompanyName : null,
                        BillToCustomerNo = model.IsCompanyPaying ? await GetCustomerForCompany(model.CompanyName) : null
                    };

                    var client = _clientFactory.CreateClient();
                    client.DefaultRequestHeaders.Add("Accept", "application/json");

                var response = await client.PostAsync(
                    $"{BCApiBaseUrl}Participants",
                    new StringContent(JsonConvert.SerializeObject(participantData), Encoding.UTF8, "application/json");

                    if (response.IsSuccessStatusCode)
                    {
                        return RedirectToAction("Confirmation", new { seminarNo = model.SeminarNo });
                    }

                    var error = await response.Content.ReadAsStringAsync();
                    ModelState.AddModelError("", $"Registration failed: {error}");
                }
                catch (System.Exception ex)
                {
                    ModelState.AddModelError("", $"An error occurred: {ex.Message}");
                }

                return View(model);
            }

            // GET: Registration/Confirmation/{seminarNo}
            public async Task<IActionResult> Confirmation(string seminarNo)
            {
                var client = _clientFactory.CreateClient();
                var response = await client.GetAsync($"{BCApiBaseUrl}Seminars('{seminarNo}')");

                if (response.IsSuccessStatusCode)
                {
                    var json = await response.Content.ReadAsStringAsync();
                    var seminar = JsonConvert.DeserializeObject<Seminar>(JObject.Parse(json)["value"].ToString());
                    ViewBag.SeminarName = seminar.Name;
                }

                return View();
            }

            private async Task<string> CreateOrFindContact(RegistrationModel model)
            {
                // Implementation to find or create contact in BC
                // Returns the contact ID
                // This would make a call to BC's Contact API
            }

            private async Task<string> GetCustomerForCompany(string companyName)
            {
                // Implementation to find or create customer in BC
                // Returns the customer ID
                // This would make a call to BC's Customer API
            }
        }
    
}

