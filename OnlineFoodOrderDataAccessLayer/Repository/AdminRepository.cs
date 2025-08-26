using Microsoft.EntityFrameworkCore.Metadata.Internal;
using OnlineFoodOrderDataAccessLayer.Models;
using System;
using System.Collections.Generic;
using System.Linq;
using System.Text;
using System.Threading.Tasks;



namespace OnlineFoodOrderDataAccessLayer.Repository
{
    public class AdminRepository //: IAdminRepository
    {
        readonly OnlineFoodOrderDBContext context;
        public AdminRepository(OnlineFoodOrderDBContext _context)
        {
            context = _context;
        }


        // Insert new food item details into the Items table.
        public bool AddItem(Item item)
        {
            try
            {
                context.Items.Add(item);
                context.SaveChanges();
                return true;
            }
            catch (Exception)
            {
                return false;
            }
        }


        // Updates the food item Pricein the Items table for a given ItemId.
        public bool UpdateItem(string itemId, decimal newPrice)
        {
            try
            {
                var item = context.Items.Find(itemId);
                if (item != null)
                {
                    item.Price = newPrice;
                    context.Items.Update(item);
                    context.SaveChanges();
                    return true;
                }
                return false;
            }
            catch (Exception)
            {
                return false;
            }
        }


        // Delete order details from the Order table for the given OrderId.
        public bool DeleteOrder(int orderId)
        {
            try
            {
                var orderdetail = context.Orders.Find(orderId);
                if (orderdetail != null)
                {
                    context.Orders.Remove(orderdetail);
                    context.SaveChanges();
                    return true;
                }
                return false;
            }
            catch (Exception)
            {
                return false;
            }
        }
    }

       
}
