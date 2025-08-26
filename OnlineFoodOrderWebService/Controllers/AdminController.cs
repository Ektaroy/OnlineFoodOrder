using Microsoft.AspNetCore.Http;
using Microsoft.AspNetCore.Mvc;
using Microsoft.EntityFrameworkCore.Metadata.Internal;
using OnlineFoodOrderAdminWebService.Controllers;
using OnlineFoodOrderAdminWebService.Models;
using OnlineFoodOrderDataAccessLayer.Repository;
using System.Collections.Generic;
using System.Reflection.Metadata;
using System.Text.Json;

namespace OnlineFoodOrderWebService.Controllers
{
    [Route("api/[controller]")]
    [ApiController]
    public class AdminController : Controller
    {
        //IAdminRepository repository;
        readonly AdminRepository repository;

        public AdminController(AdminRepository _repository)
        {
            repository = _repository;
        }


        //This method should accept an Item object of OnlineFoodOrderWebService.Models  Insert new food item details into the Items table by invoking the AddItem method of AdminRepository in DAL
        [HttpPost]
        public JsonResult addItem(Item item)
        {
            OnlineFoodOrderDataAccessLayer.Models.Item item2 = new OnlineFoodOrderDataAccessLayer.Models.Item();
            try
            {
                item2.ItemName = item.ItemName;
                item2.CategoryId = item.CategoryId;
                item2.Price = item.Price;
                item2.ItemId = item.ItemId;
                bool result = repository.AddItem(item2);
                if (result)
                    return Json("Item Added Successfully");
                else
                    return Json("Failed to Add Item");
            }
            catch(Exception)
            {
                return Json(null);
            }
            
        }


        //This method should accept itemId and newPrice as parameters. Update the price of the food item in the Items table based on ItemId by invoking the UpdateItemPrice method of AdminRepository in DAL
        [HttpPut("{itemId},{newPrice}")]
        public JsonResult updateItem(string itemId, decimal newPrice)
        {
            try
            {
                bool result = repository.UpdateItem(itemId, newPrice);
                if (result)
                    return Json("Item Updated Successfully");
                else
                    return Json("Failed to Update Item");
            }
            catch(Exception)
            {
                return Json(null);
            }
        }


        //This method should accept orderId as parameter. Delete the order from the Orders table by invoking the DeleteOrder method ofAdminRepository in DAL
        [HttpDelete("{orderId}")]
        public JsonResult deleteOrder(int orderId)
        {
            try
            {
                bool result = repository.DeleteOrder(orderId);
                if (result)
                    return Json("Order Deleted Successfully");
                else
                    return Json("Failed to Delete Order");
            }
            catch(Exception)
            {
                return Json(null);
            }
        }

    }
}
