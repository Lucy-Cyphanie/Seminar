using Microsoft.AspNetCore.Mvc;
using Newtonsoft;
using Newtonsoft.Json;
using Newtonsoft.Json.Linq;
using SeminarMVC.Models;

namespace SeminarMVC.Controllers
{
    public class SeminarController : Controller
    {
        public async Task<IActionResult> Index()
        {
            string bcSeminarUrl = "http://desktop-qo3i89i:7048/BC260/ODataV4/Company('CRONUS%20International%20Ltd.')/AvailableSeminars";

            try
            {
                using (var httpClient = new HttpClient(new HttpClientHandler
                {
                    UseDefaultCredentials = true // For Windows/NTLM authentication
                }))
                {
                    // For Basic Auth (if needed):
                    // var authHeader = Convert.ToBase64String(Encoding.UTF8.GetBytes("username:password"));
                    // httpClient.DefaultRequestHeaders.Authorization = new AuthenticationHeaderValue("Basic", authHeader);

                    // Add required headers
                    httpClient.DefaultRequestHeaders.Add("Accept", "application/json");

                    var response = await httpClient.GetAsync(bcSeminarUrl);

                    if (response.IsSuccessStatusCode)
                    {
                        var json = await response.Content.ReadAsStringAsync();
                        //Console.WriteLine("Received data: " + json); // Debug output
                        var jObject = JObject.Parse(json);
                        var seminarList = jObject["value"].ToObject<List<Seminar>>();
                        return View(seminarList ?? new List<Seminar>());
                    }
                    else
                    {
                        var error = await response.Content.ReadAsStringAsync();
                        Console.WriteLine("Error response: " + error); // Debug output
                        TempData["ErrorMessage"] = $"BC Error: {response.StatusCode} - {error}";
                        return View(new List<Seminar>());
                    }
                }
            }
            catch (Exception ex)
            {
                Console.WriteLine("Exception: " + ex.ToString()); // Debug output
                TempData["ErrorMessage"] = $"Connection Error: {ex.Message}";
                return View(new List<Seminar>());
            }
        }
    }
}


