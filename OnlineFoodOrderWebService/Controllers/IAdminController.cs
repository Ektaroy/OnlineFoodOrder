using Microsoft.AspNetCore.Mvc;
using OnlineFoodOrderAdminWebService.Models;

namespace OnlineFoodOrderAdminWebService.Controllers
{
    public interface IAdminController
    {

        JsonResult addItem(Item item);
        JsonResult updateItem(string itemId, decimal newPrice);
        JsonResult deleteOrder(int orderId);
    }
}
