using Microsoft.AspNetCore.Mvc;
using OnlineFoodOrderClient.Models;
using System.Net.Http.Json;
using System.Text.Json;

namespace OnlineFoodOrderClient.Controllers
{
    [Route("api/[controller]")]
    [ApiController]
    public class CustomerClientController : Controller
    {
        readonly IHttpClientFactory httpClientFactory;
        readonly JsonSerializerOptions jsonSerializationOption;
        public CustomerClientController(IHttpClientFactory _httpClientFactory)
        {
            httpClientFactory = _httpClientFactory;
            jsonSerializationOption = new JsonSerializerOptions
            {
                PropertyNameCaseInsensitive = true
            };
        }


        //call the customer microservice using httpclient and httpclientfactory and get all the items from the items list through Data access layer
        [HttpGet]
        public JsonResult GetAllItem()
        {
            
            HttpClient httpClient = httpClientFactory.CreateClient("CustomerServices");
            Task<HttpResponseMessage> httpResponseMessageTask = httpClient.GetAsync("api/Customer");
            httpResponseMessageTask.Wait();
            HttpResponseMessage httpResponseMesssage = httpResponseMessageTask.Result;
            if (httpResponseMesssage.IsSuccessStatusCode)
            {
                HttpContent httpContent = httpResponseMesssage.Content;
                Task<string> stringtask = httpContent.ReadAsStringAsync();
                stringtask.Wait();
                string serialization = stringtask.Result;
                var items = JsonSerializer.Deserialize<List<OnlineFoodOrderDataAccessLayer.Models.Item>>(serialization, jsonSerializationOption);
                return Json(items);
            }
            else
            {
                return Json("Something went wrong while fetching the product details");
            }
        }


        //call the customer microservice using httpclient and httpclientfactory and get all the items of a particular category from the items list through Data access layer
        [HttpGet("category/{CategoryName}")]
        public JsonResult GetItemDetails(string CategoryName)
        {
            HttpClient httpClient = httpClientFactory.CreateClient("CustomerServices");
            Task<HttpResponseMessage> httpResponseMessageTask = httpClient.GetAsync($"api/Customer/category/{CategoryName}");
            httpResponseMessageTask.Wait();
            HttpResponseMessage httpResponseMesssage = httpResponseMessageTask.Result;
            if (httpResponseMesssage.IsSuccessStatusCode)
            {
                HttpContent httpContent = httpResponseMesssage.Content;
                Task<string> stringtask = httpContent.ReadAsStringAsync();
                stringtask.Wait();
                string serialization = stringtask.Result;
                var items = JsonSerializer.Deserialize<List<OnlineFoodOrderDataAccessLayer.Models.Itemdetails>>(serialization, jsonSerializationOption);
                return Json(items);
            }
            else
            {
                return Json("Something went wrong while fetching the product details");
            }
        }


        //call the customer microservice using httpclient and httpclientfactory and get the price of a particular item from the items list through Data access layer
        [HttpGet("item/{ItemId}")]
        public JsonResult GetItemPrice(string ItemId)
        {
            decimal price = 0;
            HttpClient httpClient = httpClientFactory.CreateClient("CustomerServices");
            Task<HttpResponseMessage> httpResponseMessageTask = httpClient.GetAsync($"api/Customer/item/{ItemId}");
            httpResponseMessageTask.Wait();
            HttpResponseMessage httpResponseMesssage = httpResponseMessageTask.Result;
            if (httpResponseMesssage.IsSuccessStatusCode)
            {
                HttpContent httpContent = httpResponseMesssage.Content;
                Task<string> stringtask = httpContent.ReadAsStringAsync();
                stringtask.Wait();
                string serialization = stringtask.Result;
                price = JsonSerializer.Deserialize<decimal>(serialization, jsonSerializationOption);
            }
            else
            {
                return Json("Something went wrong while fetching the product details");
            }
            return Json(price);
        }


        //call the customer microservice using httpclient and httpclientfactory and send order object to get added into the orders list through Data access layer
        [HttpPost]
        public JsonResult PlaceOrder(Order order)
        {
            string message = string.Empty;
            HttpClient httpClient = httpClientFactory.CreateClient("CustomerServices");
            Task<HttpResponseMessage> httpResponseMessageTask = httpClient.PostAsJsonAsync($"api/Customer", order);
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
                return Json("Something went wrong while fetching the product details");
            }
            return Json(message);
        }


        //call the customer microservice using httpclient and httpclientfactory and send order object to get added into the orders list through Data access layer
        [HttpPut]
        public JsonResult UpdateOrder(Customer customer)
        {
            string message = string.Empty;
            HttpClient httpClient = httpClientFactory.CreateClient("CustomerServices");
            Task<HttpResponseMessage> httpResponseMessageTask = httpClient.PutAsJsonAsync($"api/Customer", customer);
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
                return Json("Something went wrong while fetching the product details");
            }
            return Json(message);
        }
    }
}
