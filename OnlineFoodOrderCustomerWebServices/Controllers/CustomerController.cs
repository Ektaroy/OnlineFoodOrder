using Microsoft.AspNetCore.Mvc;
using Microsoft.EntityFrameworkCore.Metadata.Internal;
using OnlineFoodOrderCustomerWebServices.Models;
using OnlineFoodOrderDataAccessLayer.Repository;
using System.Data.Common;
using System.Reflection.Metadata;
using static System.Runtime.InteropServices.JavaScript.JSType;

namespace OnlineFoodOrderCustomerWebServices.Controllers
{
    [ApiController]
    [Route("api/[controller]")]
    public class CustomerController : Controller
    {
        readonly CustomerRepository repository;
        public CustomerController(CustomerRepository _repository)
        {
            repository = _repository;
        }


        // Get all food item details from Items table by invoking the GetAllItems method of CustomerRepository in DAL
        [HttpGet]
        public JsonResult GetAllItem()
        {
            try
            {
                var itemsList = repository.GetAllItem();
                if (itemsList != null && itemsList.Count > 0)
                    return Json(itemsList);
                else
                    return Json(null);
            }
            catch(Exception)
            {
                return Json(null);
            }
        }


        // This method should accept categoryName as parameter. Get all food item details available under a given categoryName from Items table by invoking the GetItemDetails method of CustomerRepository in DAL
        [HttpGet("category/{CategoryName}")]
        public JsonResult GetItemDetails(string CategoryName)
        {
            try
            {
                var itemsList = repository.GetItemDetails(CategoryName);
                if (itemsList != null && itemsList.Count > 0)
                    return Json(itemsList);
                else
                    return Json(null);
            }
            catch (Exception)
            {
                return Json(null);
            }
        }


        // This method should accept itemId as parameter. Fetch the price of the food item for the given itemId, from the Items table by invoking GetItemPrice method of CustomerRepository in DAL.
        
        [HttpGet("item/{ItemId}")]
        public JsonResult GetItemPrice(string ItemId)
        {
            try
            {
                var price = repository.GetItemPrice(ItemId);
                if (price > 0)
                    return Json(price);
                else
                    return Json(0);
            }
            catch (Exception)
            {
                return Json(0);
            }
        }


        // This method should accept an Order object of OnlineFoodOrderWebService.Models as parameter Place food order by invoking the PlaceOrder method of CustomerRepository using the provided order details.
        [HttpPost]
        public JsonResult PlaceOrder(Order order)
        {

            decimal totalprice;
            int orderId;

            try
            {
                int result = repository.PlaceOrder(order.CustomerId, order.ItemId, order.Quantity, order.DeliveryAddress, order.OrderDate, out totalprice, out orderId);
                if (result > 0)
                    return Json("Order placed successfully");
                else
                    return Json("Order placement failed");
            }
            catch (Exception)
            {
                return Json("Error Occured");
            }
        }


        // This method should accept a Customer object of OnlineFoodOrderWebService.Models as parameter Update the address and phone number of the customer by invoking the UpdateCustomerDetails method of CustomerRepository using the provided order details
        [HttpPut]
        public JsonResult UpdateCustomerDetails(Customer customer)
        {
            bool result = repository.UpdateCustomerDetails(customer.CustomerId, customer.Address, customer.PhoneNumber);
            if (result)
                return Json("Customer details updated successfully");
            else
                return Json("Updation failed");
        }
    }
}
