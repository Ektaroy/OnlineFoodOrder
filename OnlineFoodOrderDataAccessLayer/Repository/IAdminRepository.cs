using OnlineFoodOrderDataAccessLayer.Models;
using System;
using System.Collections.Generic;
using System.Linq;
using System.Text;
using System.Threading.Tasks;

namespace OnlineFoodOrderDataAccessLayer.Repository
{
    public interface IAdminRepository
    {
        bool AddItem(Item item);
        bool UpdateItem(string itemId, decimal newPrice);
        bool DeleteOrder(int orderId);

    }
}
