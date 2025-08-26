using Microsoft.Data.SqlClient;
using Microsoft.EntityFrameworkCore;
using Microsoft.EntityFrameworkCore.Metadata.Internal;
using OnlineFoodOrderDataAccessLayer.Models;
using System.Runtime.Intrinsics.X86;

namespace OnlineFoodOrderDataAccessLayer.Repository
{
    public class CustomerRepository
    {
        readonly OnlineFoodOrderDBContext context;
        public CustomerRepository(OnlineFoodOrderDBContext _context)
        {
            context = _context;
        }


        //Get all food item details available, from the Items table.
        public List<Item> GetAllItem()
        {
            List<Item> items = new List<Item>();
            try
            {
                items = context.Items.ToList();
            }
            catch (Exception)
            {
                return null;
            }
            return items;
        }


        // Get all food item details available under a given CategoryName. 
        public List<Itemdetails> GetItemDetails(string CategoryName)
        {
            List<Itemdetails> items = new List<Itemdetails>();
            try
            {
                //Get all food item details available
                items = (from c in context.Categories
                         join i in context.Items on c.CategoryId equals i.CategoryId
                         where c.CategoryName == CategoryName
                         select new Itemdetails
                         {
                             CategoryName = c.CategoryName,
                             ItemId = i.ItemId,
                             ItemName = i.ItemName,
                             Price = i.Price
                         }).ToList();
            }
            catch (Exception)
            {
                return null;
            }
            return items;
        }


        // Get price of an item based on item id from the context database 
        public decimal GetItemPrice(string ItemId)
        {
            decimal price = 0;
            try
            {
                price = (from item in context.Items
                         where item.ItemId == ItemId
                         select item.Price).FirstOrDefault();
            }
            catch (Exception)
            {
                price = 0;
            }
            return price;
        }
        //Stored Procedure to place order using USP_AddOrderDetails stored procedure present in the database and get the total price and order id as output parameters
        public int PlaceOrder(int customerId, string itemId, int quantity, string deliveryAddress, DateTime orderdate, out decimal totalPrice, out int orderId)
        {
            int result = 0;
            totalPrice = -1;
            orderId = -1;
            int resultvalue = 0;
            try
            {
                SqlParameter prmcustomerId = new SqlParameter("@CustomerId", customerId);
                SqlParameter prmitemId = new SqlParameter("@ItemId", itemId);
                SqlParameter prmquantity = new SqlParameter("@Quantity", quantity);
                SqlParameter prmdeliveryAddress = new SqlParameter("@DeliveryAddress", deliveryAddress);
                SqlParameter prmorderdate = new SqlParameter("@OrderDate", orderdate);

                SqlParameter prmtotalPrice = new SqlParameter("@TotalPrice", System.Data.SqlDbType.Money);
                prmtotalPrice.Direction = System.Data.ParameterDirection.Output;
                SqlParameter prmorderId = new SqlParameter("@OrderId", System.Data.SqlDbType.Int);
                prmorderId.Direction = System.Data.ParameterDirection.Output;

                SqlParameter prmReturnResult = new SqlParameter("@ReturnResult", System.Data.SqlDbType.Int);
                prmReturnResult.Direction = System.Data.ParameterDirection.Output;

                resultvalue = context.Database.ExecuteSqlRaw("EXEC @ReturnResult = usp_AddOrderDetails @CustomerId,@ItemId, @Quantity, @DeliveryAddress, @OrderDate, @TotalPrice OUT, @OrderId OUT",
                    new[] { prmReturnResult, prmcustomerId, prmitemId, prmquantity, prmdeliveryAddress, prmorderdate, prmtotalPrice, prmorderId });
                result = Convert.ToInt32(prmReturnResult.Value);
                if (resultvalue > 0)
                {
                    totalPrice = Convert.ToDecimal(prmtotalPrice.Value);
                    orderId = Convert.ToInt32(prmorderId.Value);
                }else
                {
                    totalPrice = 0;
                    orderId = 0;
                }
            }
            catch(Exception)
            {
                totalPrice = 0;
                orderId = 0;
                result = -99;
            }

            return result;
        }


        // Update customer details like address and phone number in the context database
        public bool UpdateCustomerDetails(int customerId, string address, string phoneNumber)
        {
            bool result = false;
            var customer = context.Customers.Find(customerId);
            try
            {
                if (customer != null)
                {
                    customer.Address = address;
                    customer.PhoneNumber = phoneNumber;
                    context.SaveChanges();
                    result = true;
                }
                else result = false;

            }
            catch (Exception)
            {
                result = false;
            }
            return result;
        }


    }
    
}
