using Microsoft.AspNetCore.Mvc;
using OnlineFoodOrderServices.Models;

namespace OnlineFoodOrderServices.Controllers
{
    public interface IAdminController
    {

        JsonResult addItem(Item item);
        JsonResult updateItem(string itemId, decimal newPrice);
        JsonResult deleteOrder(int orderId);
    }
}
