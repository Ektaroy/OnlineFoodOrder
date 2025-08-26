using Microsoft.AspNetCore.Mvc;
using OnlineFoodOrderClient.Models;
using System.Net.Http.Json;
using System.Text.Json;

namespace OnlineFoodOrderClient.Controllers
{
    [Route("api/[controller]")]
    [ApiController]
    public class AdminClientController : Controller
    {
        readonly IHttpClientFactory httpClientFactory;
        readonly JsonSerializerOptions jsonSerializationOption;
        public AdminClientController(IHttpClientFactory _httpClientFactory)
        {
            httpClientFactory = _httpClientFactory;
            jsonSerializationOption = new JsonSerializerOptions
            {
                PropertyNameCaseInsensitive = true
            };
        }

        //call the admin microservice using httpclient and httpclientfactory and send item object to get added into the items list through Data access layer
        [HttpPost]
        public JsonResult AddItem(Item item)
        {
            string message = string.Empty;
            HttpClient httpClient = httpClientFactory.CreateClient("AdminServices");
            Task<HttpResponseMessage> httpResponseMessageTask = httpClient.PostAsJsonAsync("api/Admin", item);
            httpResponseMessageTask.Wait();
            HttpResponseMessage httpResponseMesssage = httpResponseMessageTask.Result;
            if (httpResponseMesssage.IsSuccessStatusCode)
            {
                HttpContent httpContent = httpResponseMesssage.Content;
                Task<string> stringtask = httpContent.ReadAsStringAsync();
                stringtask.Wait();
                string serialization = stringtask.Result;
                message = JsonSerializer.Deserialize<string>(serialization, jsonSerializationOption);
            }
            else
            {
                Json("Something went wrong while fetching the product details");
            }
            return Json(message);
        }


        //call the admin microservice using httpclient and httpclientfactory and send itemId and newPrice to update the price of the item through Data access layer
        [HttpPut("{itemId},{newPrice}")]
        public JsonResult updateItem(string itemId, decimal newPrice)
        {
            string message = string.Empty;
            HttpClient httpClient = httpClientFactory.CreateClient("AdminServices");
            Task<HttpResponseMessage> httpResponseMessageTask = httpClient.PutAsync($"api/Admin/{itemId},{newPrice}", null);
            httpResponseMessageTask.Wait();
            HttpResponseMessage httpResponseMesssage = httpResponseMessageTask.Result;
            if (httpResponseMesssage.IsSuccessStatusCode)
            {
                HttpContent httpContent = httpResponseMesssage.Content;
                Task<string> stringtask = httpContent.ReadAsStringAsync();
                stringtask.Wait();
                string serialization = stringtask.Result;
                message = JsonSerializer.Deserialize<string>(serialization, jsonSerializationOption);
            }
            else
            {
                Json("Something went wrong while fetching the product details");
            }
            return Json(message);
        }



        //call the admin microservice using httpclient and httpclientfactory and send orderId to delete the order from the orders list through Data access layer
        [HttpDelete("{orderId}")]
        public JsonResult deleteOrder(int orderId)
        {
            string message = string.Empty;
            HttpClient httpClient = httpClientFactory.CreateClient("AdminServices");
            Task<HttpResponseMessage> httpResponseMessageTask = httpClient.DeleteAsync($"api/Admin/{orderId}");
            httpResponseMessageTask.Wait();
            HttpResponseMessage httpResponseMesssage = httpResponseMessageTask.Result;
            if (httpResponseMesssage.IsSuccessStatusCode)
            {
                HttpContent httpContent = httpResponseMesssage.Content;
                Task<string> stringtask = httpContent.ReadAsStringAsync();
                stringtask.Wait();
                string serialization = stringtask.Result;
                message = JsonSerializer.Deserialize<string>(serialization, jsonSerializationOption);
            }
            else
            {
                Json("Something went wrong while fetching the product details");
            }
            return Json(message);
        }
    }
}
